import { Injectable } from '@angular/core';
import { HttpClient } from '@angular/common/http';
import { Observable } from 'rxjs';

@Injectable({
  providedIn: 'root'
})
export class FollowService {
  private apiUrl = 'http://localhost:8080/api/follows';
  constructor(private http: HttpClient) {}
  followUser(followerId: number, followingId: number): Observable<any> {
    return this.http.post(`${this.apiUrl}/follow`, { followerId, followingId });
  }
  unfollowUser(followerId: number, followingId: number): Observable<any> {
    return this.http.post(`${this.apiUrl}/unfollow`, { followerId, followingId });
  }
  checkFollowing(followerId: number, followingId: number): Observable<any> {
    return this.http.get(`${this.apiUrl}/check/${followerId}/${followingId}`);
  }
  getFollowers(userId: number): Observable<any> {
    return this.http.get(`${this.apiUrl}/followers/${userId}`);
  }
  getFollowing(userId: number): Observable<any> {
    return this.http.get(`${this.apiUrl}/following/${userId}`);
  }
  getFollowCounts(userId: number): Observable<any> {
    return this.http.get(`${this.apiUrl}/counts/${userId}`);
  }
}