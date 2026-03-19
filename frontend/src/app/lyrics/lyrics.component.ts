import { Component, Input, OnChanges, SimpleChanges, ElementRef, ViewChild } from '@angular/core';
import { Song } from '../models/music.model';

interface LyricLine {
  time: number;
  text: string;
}

@Component({
  selector: 'app-lyrics',
  template: `
    <div class="lyrics-container" *ngIf="song && parsedLyrics.length > 0 && showLyrics">
      <div class="lyrics-content" #lyricsContent>
        <div *ngFor="let line of getVisibleLyrics(); let i = index"
             class="lyric-line"
             [class.active]="line.time === parsedLyrics[currentLineIndex]?.time">
          {{ line.text }}
        </div>
      </div>
    </div>
  `,
  styles: [`
    .lyrics-container {
      position: fixed;
      bottom: 100px;
      left: 50%;
      transform: translateX(-50%);
      width: 80%;
      max-width: 600px;
      background: rgba(255, 255, 255, 0.15);
      border-radius: 16px;
      padding: 12px 20px;
      box-shadow: 0 2px 12px rgba(0, 0, 0, 0.1);
      z-index: 1000;
      backdrop-filter: blur(8px);
      border: 1px solid rgba(255, 255, 255, 0.2);
    }
    .lyrics-content {
      max-height: 100px;
      overflow-y: hidden;
      display: flex;
      flex-direction: column;
      align-items: center;
    }
    .lyric-line {
      color: rgba(80, 80, 80, 0.7);
      padding: 3px 10px;
      margin: 1px 0;
      border-radius: 4px;
      transition: all 0.3s ease;
      font-size: 13px;
      line-height: 1.5;
      text-align: center;
    }
    .lyric-line.active {
      background: rgba(102, 126, 234, 0.2);
      color: #4a5cd6;
      font-weight: 600;
      font-size: 15px;
      text-shadow: 0 0 1px rgba(255, 255, 255, 0.5);
    }
  `]
})
export class LyricsComponent implements OnChanges {
  @Input() song: Song | null = null;
  @Input() currentTime: number = 0;
  @Input() isPlaying: boolean = false;
  @ViewChild('lyricsContent') lyricsContent!: ElementRef;
  parsedLyrics: LyricLine[] = [];
  currentLineIndex: number = -1;
  showLyrics: boolean = false;
  ngOnChanges(changes: SimpleChanges): void {
    if (changes['song'] && this.song?.lyrics) {
      this.parseLyrics(this.song.lyrics);
    }
    if (changes['currentTime'] && this.parsedLyrics.length > 0) {
      this.updateCurrentLine();
    }
    if (changes['isPlaying']) {
      this.showLyrics = this.isPlaying;
    }
  }
  private parseLyrics(lyrics: string): void {
    this.parsedLyrics = [];
    const lines = lyrics.split('\n');
    for (const line of lines) {
      const match = line.match(/\[(\d{2}):(\d{2})\.(\d{2})\](.*)/);
      if (match) {
        const minutes = parseInt(match[1], 10);
        const seconds = parseInt(match[2], 10);
        const milliseconds = parseInt(match[3], 10);
        const time = minutes * 60 + seconds + milliseconds / 100;
        const text = match[4].trim();
        if (text) {
          this.parsedLyrics.push({ time, text });
        }
      }
    }
    this.currentLineIndex = -1;
  }
  private updateCurrentLine(): void {
    if (!this.parsedLyrics.length) return;
    let newIndex = -1;
    for (let i = 0; i < this.parsedLyrics.length; i++) {
      if (this.currentTime >= this.parsedLyrics[i].time) {
        newIndex = i;
      } else {
        break;
      }
    }
    if (newIndex !== this.currentLineIndex) {
      this.currentLineIndex = newIndex;
      this.scrollToActiveLine();
    }
  }
  private scrollToActiveLine(): void {
    if (this.currentLineIndex < 0 || !this.lyricsContent) return;
    const container = this.lyricsContent.nativeElement;
    const activeLine = container.querySelector(`[data-index="${this.currentLineIndex}"]`);
    if (activeLine) {
      activeLine.scrollIntoView({
        behavior: 'smooth',
        block: 'center'
      });
    }
  }
  getVisibleLyrics(): LyricLine[] {
    if (!this.parsedLyrics.length) return [];
    const start = Math.max(0, this.currentLineIndex - 2);
    const end = Math.min(this.parsedLyrics.length, this.currentLineIndex + 3);
    return this.parsedLyrics.slice(start, end);
  }
}