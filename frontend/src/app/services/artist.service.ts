import { Injectable } from '@angular/core';
import { HttpClient } from '@angular/common/http';
import { Observable } from 'rxjs';
import { ApiResponse, Artist } from '../models/music.model';

@Injectable({
  providedIn: 'root'
})
export class ArtistService {
  private apiUrl = 'http://localhost:8080/api/artists';
  constructor(private http: HttpClient) {}
  getAllArtists(): Observable<ApiResponse<Artist[]>> {
    return this.http.get<ApiResponse<Artist[]>>(this.apiUrl);
  }
  getArtistById(id: number): Observable<ApiResponse<Artist>> {
    return this.http.get<ApiResponse<Artist>>(`${this.apiUrl}/${id}`);
  }
}