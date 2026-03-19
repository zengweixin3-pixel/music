import { Injectable } from '@angular/core';
import { Subject } from 'rxjs';
import { Song } from '../models/music.model';
import { UserService } from './user.service';
import { AuthService } from './auth.service';

@Injectable({
  providedIn: 'root'
})
export class PlayerService {
  private currentSongSubject = new Subject<Song | null>();
  private isPlayingSubject = new Subject<boolean>();
  private currentTimeSubject = new Subject<number>();
  private durationSubject = new Subject<number>();
  private volumeSubject = new Subject<number>();
  private currentSong: Song | null = null;
  private isPlaying = false;
  private audio: HTMLAudioElement | null = null;
  private songList: Song[] = [];
  private currentIndex = -1;
  private listeningTimeTimer: any = null;
  private accumulatedListeningTime = 0;
  private lastUpdateTime = 0;
  currentSong$ = this.currentSongSubject.asObservable();
  isPlaying$ = this.isPlayingSubject.asObservable();
  currentTime$ = this.currentTimeSubject.asObservable();
  duration$ = this.durationSubject.asObservable();
  volume$ = this.volumeSubject.asObservable();
  constructor(
    private userService: UserService,
    private authService: AuthService
  ) {
    this.audio = new Audio();
    this.audio.addEventListener('ended', () => {
      this.isPlaying = false;
      this.isPlayingSubject.next(false);
      this.stopListeningTimer();
    });
    this.audio.addEventListener('timeupdate', () => {
      if (this.audio) {
        this.currentTimeSubject.next(this.audio.currentTime);
      }
    });
    this.audio.addEventListener('loadedmetadata', () => {
      if (this.audio) {
        this.durationSubject.next(this.audio.duration);
      }
    });
    this.audio.addEventListener('error', (error) => {
      console.error('音频加载错误:', error);
      console.error('当前音频URL:', this.audio?.src);
      this.isPlaying = false;
      this.isPlayingSubject.next(false);
      this.stopListeningTimer();
    });
    this.audio.addEventListener('pause', () => {
      this.stopListeningTimer();
    });
    this.audio.addEventListener('play', () => {
      this.startListeningTimer();
    });
  }
  playSong(song: Song): void {
    if (this.currentSong?.id === song.id && this.isPlaying) {
      this.pause();
      return;
    }
    this.currentSong = song;
    if (song.audioUrl) {
      if (this.audio) {
        this.audio.pause();
        this.audio.currentTime = 0;
      }
      console.log('开始播放:', song.title, song.audioUrl);
      this.audio!.src = song.audioUrl;
      this.audio!.load();
      this.audio!.play().catch(error => {
        console.error('播放失败:', error);
        console.error('错误详情:', error.message);
        console.error('音频URL:', song.audioUrl);
        this.isPlaying = false;
        this.isPlayingSubject.next(false);
      });
      this.isPlaying = true;
      this.currentSongSubject.next(song);
      this.isPlayingSubject.next(true);
    } else {
      console.error('歌曲没有音频URL:', song);
    }
  }
  setSongList(songs: Song[]): void {
    this.songList = songs;
  }
  playNext(): void {
    if (this.songList.length === 0) return;
    this.currentIndex = (this.currentIndex + 1) % this.songList.length;
    this.playSong(this.songList[this.currentIndex]);
  }
  playPrevious(): void {
    if (this.songList.length === 0) return;
    this.currentIndex = this.currentIndex <= 0 ? this.songList.length - 1 : this.currentIndex - 1;
    this.playSong(this.songList[this.currentIndex]);
  }
  pause(): void {
    if (this.audio) {
      this.audio.pause();
      this.isPlaying = false;
      this.isPlayingSubject.next(false);
    }
  }
  resume(): void {
    if (this.audio) {
      this.audio.play();
      this.isPlaying = true;
      this.isPlayingSubject.next(true);
    }
  }
  getCurrentSong(): Song | null {
    return this.currentSong;
  }
  getIsPlaying(): boolean {
    return this.isPlaying;
  }
  setVolume(volume: number): void {
    if (this.audio) {
      this.audio.volume = volume;
      this.volumeSubject.next(volume);
    }
  }
  seekTo(time: number): void {
    if (this.audio) {
      this.audio.currentTime = time;
    }
  }
  getCurrentTime(): number {
    return this.audio?.currentTime || 0;
  }
  getDuration(): number {
    return this.audio?.duration || 0;
  }
  private startListeningTimer(): void {
    this.lastUpdateTime = Date.now();
    if (this.listeningTimeTimer) {
      clearInterval(this.listeningTimeTimer);
    }
    this.listeningTimeTimer = setInterval(() => {
      const now = Date.now();
      const elapsed = Math.floor((now - this.lastUpdateTime) / 1000);
      this.accumulatedListeningTime += elapsed;
      this.lastUpdateTime = now;
      if (this.accumulatedListeningTime >= 30) {
        this.saveListeningTime();
      }
    }, 1000);
  }
  private stopListeningTimer(): void {
    if (this.listeningTimeTimer) {
      clearInterval(this.listeningTimeTimer);
      this.listeningTimeTimer = null;
    }
    if (this.accumulatedListeningTime > 0) {
      this.saveListeningTime();
    }
  }
  private saveListeningTime(): void {
    const currentUser = this.authService.getUser();
    if (currentUser?.id && this.accumulatedListeningTime > 0) {
      this.userService.updateListeningTime(currentUser.id, this.accumulatedListeningTime).subscribe({
        next: (response) => {
          if (response.data) {
            this.authService.updateUser(response.data);
          }
          this.accumulatedListeningTime = 0;
        },
        error: (error) => {
          console.error('更新听歌时长失败', error);
        }
      });
    }
  }
}