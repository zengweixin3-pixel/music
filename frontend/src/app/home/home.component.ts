import { Component, OnInit } from '@angular/core';
import { SongService } from '../services/song.service';
import { ArtistService } from '../services/artist.service';
import { AlbumService } from '../services/album.service';
import { Song, Artist, Album } from '../models/music.model';

@Component({
  selector: 'app-home',
  templateUrl: './home.component.html',
  styleUrls: ['./home.component.css']
})
export class HomeComponent implements OnInit {
  topSongs: Song[] = [];
  artists: Artist[] = [];
  albums: Album[] = [];
  loading = true;
  showAllSongs = false;
  searchTerm = '';
  constructor(
    private songService: SongService,
    private artistService: ArtistService,
    private albumService: AlbumService
  ) {}
  ngOnInit(): void {
    this.loadData();
  }
  loadData(): void {
    this.loading = true;
    this.songService.getTopSongs().subscribe({
      next: (response) => {
        this.topSongs = response.data || [];
      },
      error: (error) => console.error('加载热门歌曲失败', error)
    });
    this.artistService.getAllArtists().subscribe({
      next: (response) => {
        this.artists = response.data || [];
      },
      error: (error) => console.error('加载歌手失败', error)
    });
    this.albumService.getAllAlbums().subscribe({
      next: (response) => {
        this.albums = response.data || [];
        this.loading = false;
      },
      error: (error) => {
        console.error('加载专辑失败', error);
        this.loading = false;
      }
    });
  }
  toggleShowAllSongs(): void {
    this.showAllSongs = !this.showAllSongs;
  }
  get displayedSongs(): Song[] {
    let songs = this.showAllSongs ? this.topSongs : this.topSongs.slice(0, 8);
    if (this.searchTerm.trim()) {
      const term = this.searchTerm.toLowerCase();
      songs = songs.filter(song => {
        const title = song.title?.toLowerCase() || '';
        const artistName = song.album?.artist?.name?.toLowerCase() || '';
        return title.includes(term) || artistName.includes(term);
      });
    }
    return songs;
  }
}