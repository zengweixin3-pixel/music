import { Component, Input } from '@angular/core';
import { Router } from '@angular/router';
import { Album } from '../models/music.model';
import { SongService } from '../services/song.service';

@Component({
  selector: 'app-album-list',
  templateUrl: './album-list.component.html',
  styleUrls: ['./album-list.component.css']
})
export class AlbumListComponent {
  @Input() albums: Album[] = [];
  constructor(
    private router: Router,
    private songService: SongService
  ) {}
  onImageError(event: any): void {
    event.target.style.display = 'none';
  }
  onAlbumClick(album: Album): void {
    if (album.id) {
      this.songService.getSongsByAlbum(album.id).subscribe({
        next: (response) => {
          const songs = response.data || [];
          if (songs.length > 0 && songs[0].id) {
            this.router.navigate(['/song', songs[0].id]);
          }
        },
        error: (error) => {
          console.error('获取专辑歌曲失败', error);
        }
      });
    }
  }
}