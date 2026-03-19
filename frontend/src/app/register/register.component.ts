import { Component } from '@angular/core';
import { FormBuilder, FormGroup, Validators } from '@angular/forms';
import { Router } from '@angular/router';
import { AuthService } from '../services/auth.service';
import { RegisterRequest } from '../models/music.model';

@Component({
  selector: 'app-register',
  templateUrl: './register.component.html',
  styleUrls: ['./register.component.css']
})
export class RegisterComponent {
  registerForm: FormGroup;
  loading = false;
  errorMessage = '';
  constructor(
    private fb: FormBuilder,
    private authService: AuthService,
    private router: Router
  ) {
    this.registerForm = this.fb.group({
      username: ['', [Validators.required, Validators.minLength(3)]],
      password: ['', [Validators.required, Validators.minLength(6)]],
      email: ['', [Validators.required, Validators.email]],
      nickname: ['']
    });
  }
  onSubmit(): void {
    if (this.registerForm.invalid) {
      return;
    }
    this.loading = true;
    this.errorMessage = '';
    const request: RegisterRequest = this.registerForm.value;
    this.authService.register(request).subscribe({
      next: (response) => {
        console.log('注册响应:', response);
        if (response && response.data) {
          localStorage.setItem('token', response.data.token);
          localStorage.setItem('user', JSON.stringify(response.data.user));
          this.authService.updateAuthStatus();
          this.router.navigate(['/home']);
        } else {
          this.errorMessage = '注册失败，服务器返回数据异常';
          this.loading = false;
        }
      },
      error: (error) => {
        console.error('注册错误:', error);
        this.errorMessage = error.error?.message || error.message || '注册失败，请稍后重试';
        this.loading = false;
      }
    });
  }
  goToLogin(): void {
    this.router.navigate(['/login']);
  }
}