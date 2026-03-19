import { Component, Input, OnInit, OnChanges, SimpleChanges, OnDestroy, Output, EventEmitter } from '@angular/core';
import { Router } from '@angular/router';
import { FollowService } from '../services/follow.service';
import { AuthService } from '../services/auth.service';
import { User } from '../models/music.model';
import { Subscription } from 'rxjs';

@Component({
  selector: 'app-user-info-modal',
  templateUrl: './user-info-modal.component.html',
  styleUrls: ['./user-info-modal.component.css']
})
export class UserInfoModalComponent implements OnInit, OnChanges, OnDestroy {
  @Input() user: User | null = null;
  @Input() isVisible: boolean = false;
  @Output() closeModal = new EventEmitter<void>();
  isFollowing: boolean = false;
  followersCount: number = 0;
  followingCount: number = 0;
  private followStatusSubscription: Subscription | null = null;
  private followCountsSubscription: Subscription | null = null;
  constructor(
    private router: Router,
    private followService: FollowService,
    private authService: AuthService
  ) {}
  ngOnInit(): void {
    if (this.user) {
      this.loadFollowStatus();
      this.loadFollowCounts();
    }
  }
  ngOnChanges(changes: SimpleChanges): void {
    if (changes['user'] && this.user) {
      this.isFollowing = false;
      this.followersCount = 0;
      this.followingCount = 0;
      this.loadFollowStatus();
      this.loadFollowCounts();
    }
    if (changes['isVisible'] && this.isVisible && this.user) {
      this.isFollowing = false;
      this.followersCount = 0;
      this.followingCount = 0;
      this.loadFollowStatus();
      this.loadFollowCounts();
    }
  }
  ngOnDestroy(): void {
    if (this.followStatusSubscription) {
      this.followStatusSubscription.unsubscribe();
    }
    if (this.followCountsSubscription) {
      this.followCountsSubscription.unsubscribe();
    }
  }
  loadFollowStatus(): void {
    if (this.followStatusSubscription) {
      this.followStatusSubscription.unsubscribe();
    }
    const currentUser = this.authService.getUser();
    if (currentUser && this.user && currentUser.id && this.user.id) {
      this.followStatusSubscription = this.followService.checkFollowing(currentUser.id, this.user.id).subscribe({
        next: (response) => {
          this.isFollowing = response.isFollowing;
        },
        error: (error) => console.error('检查关注状态失败', error)
      });
    }
  }
  loadFollowCounts(): void {
    if (this.followCountsSubscription) {
      this.followCountsSubscription.unsubscribe();
    }
    if (this.user && this.user.id) {
      this.followCountsSubscription = this.followService.getFollowCounts(this.user.id).subscribe({
        next: (response) => {
          this.followersCount = response.followersCount;
          this.followingCount = response.followingCount;
        },
        error: (error) => console.error('加载关注数量失败', error)
      });
    }
  }
  toggleFollow(): void {
    const currentUser = this.authService.getUser();
    if (!currentUser || !this.user || !currentUser.id || !this.user.id) return;
    if (this.isFollowing) {
      this.followService.unfollowUser(currentUser.id, this.user.id).subscribe({
        next: (response: any) => {
          this.isFollowing = false;
          this.followersCount--;
        },
        error: (error: any) => console.error('取消关注失败', error)
      });
    } else {
      this.followService.followUser(currentUser.id, this.user.id).subscribe({
        next: (response: any) => {
          this.isFollowing = true;
          this.followersCount++;
        },
        error: (error: any) => console.error('关注失败', error)
      });
    }
  }
  sendMessage(): void {
    if (this.user && this.user.id) {
      this.close();
      this.router.navigate(['/message-center', this.user.id]);
    }
  }
  close(): void {
    this.isVisible = false;
    this.closeModal.emit();
  }
  formatListeningTime(minutes: number | undefined): string {
    if (!minutes || minutes === 0) return '0分钟';
    if (minutes < 60) return `${minutes}分钟`;
    const hours = Math.floor(minutes / 60);
    const mins = minutes % 60;
    if (mins === 0) return `${hours}小时`;
    return `${hours}小时${mins}分钟`;
  }
  getAvatarUrl(avatar: string): string {
    if (!avatar) return '';
    if (avatar.startsWith('http')) return avatar;
    if (avatar.startsWith('/')) return `http://localhost:8080${avatar}`;
    return avatar;
  }
  getAvatarInitial(): string {
    if (!this.user) return '?';
    return this.user.nickname?.charAt(0) || this.user.username?.charAt(0) || '?';
  }
  onImageError(event: any): void {
    event.target.style.display = 'none';
  }
}