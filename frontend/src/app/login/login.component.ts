import { Component } from '@angular/core';
import { FormBuilder, FormGroup, Validators } from '@angular/forms';
import { Router } from '@angular/router';
import { AuthService } from '../services/auth.service';
import { LoginRequest } from '../models/music.model';

@Component({
  selector: 'app-login',
  templateUrl: './login.component.html',
  styleUrls: ['./login.component.css']
})
export class LoginComponent {
  loginForm: FormGroup;
  loading = false;
  errorMessage = '';
  constructor(
    private fb: FormBuilder,
    private authService: AuthService,
    private router: Router
  ) {
    this.loginForm = this.fb.group({
      username: ['', [Validators.required]],
      password: ['', [Validators.required]]
    });
  }
  onSubmit(): void {
    if (this.loginForm.invalid) {
      return;
    }
    this.loading = true;
    this.errorMessage = '';
    const request: LoginRequest = this.loginForm.value;
    this.authService.login(request).subscribe({
      next: (response) => {
        console.log('登录响应:', response);
        if (response && response.data) {
          localStorage.setItem('token', response.data.token);
          localStorage.setItem('user', JSON.stringify(response.data.user));
          this.authService.updateAuthStatus();
          this.router.navigate(['/home']);
        } else {
          this.errorMessage = '登录失败，服务器返回数据异常';
          this.loading = false;
        }
      },
      error: (error) => {
        console.error('登录错误:', error);
        this.errorMessage = error.error?.message || error.message || '登录失败，请检查用户名和密码';
        this.loading = false;
      }
    });
  }
  goToRegister(): void {
    this.router.navigate(['/register']);
  }
}