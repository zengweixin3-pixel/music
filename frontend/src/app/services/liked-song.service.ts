import { Injectable } from '@angular/core';
import { HttpClient } from '@angular/common/http';
import { Observable } from 'rxjs';
import { Song } from '../models/music.model';

@Injectable({
  providedIn: 'root'
})
export class LikedSongService {
  private apiUrl = 'http://localhost:8080/api/liked-songs';
  constructor(private http: HttpClient) {}
  getUserLikedSongs(userId: number): Observable<any[]> {
    return this.http.get<any[]>(`${this.apiUrl}/user/${userId}`);
  }
  likeSong(userId: number, songId: number): Observable<any> {
    return this.http.post(`${this.apiUrl}/like`, null, {
      params: { userId: userId.toString(), songId: songId.toString() }
    });
  }
  unlikeSong(userId: number, songId: number): Observable<void> {
    return this.http.delete<void>(`${this.apiUrl}/unlike`, {
      params: { userId: userId.toString(), songId: songId.toString() }
    });
  }
  checkSongLiked(userId: number, songId: number): Observable<boolean> {
    return this.http.get<boolean>(`${this.apiUrl}/check`, {
      params: { userId: userId.toString(), songId: songId.toString() }
    });
  }
  getRanking(): Observable<any[]> {
    return this.http.get<any[]>(`${this.apiUrl}/ranking`);
  }
}