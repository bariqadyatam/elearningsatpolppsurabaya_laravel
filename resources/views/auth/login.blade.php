<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>E-Learning Satpol PP | Log in</title>

    <!-- Google Font: Source Sans Pro -->
    <link rel="stylesheet"
        href="https://fonts.googleapis.com/css?family=Source+Sans+Pro:300,400,400i,700&display=fallback">
    <!-- Font Awesome -->
    <link rel="stylesheet" href="assets/plugins/fontawesome-free/css/all.min.css">
    <!-- icheck bootstrap -->
    <link rel="stylesheet" href="assets/plugins/icheck-bootstrap/icheck-bootstrap.min.css">
    <!-- Theme style -->
    <link rel="stylesheet" href="assets/dist/css/adminlte.min.css">
    <style>
        html {
            height: 100%;
            padding: 0;
        }

        body {
            margin: 0;
            padding: 0;
        }

        .bg {
            background-image: url('assets/bg.jpg');
            background-size: cover;
            background-position: center;
            background-repeat: no-repeat;
            background-attachment: fixed;

            position: fixed;
            top: 0;
            right: 0;
            bottom: 0;
            left: 0;

            z-index: -1;
            opacity: 1;
        }

        .bg2 {
            animation-direction: alternate-reverse;
            animation-duration: 4s;
        }

        .bg3 {
            animation-duration: 5s;
        }

        .content {
            background-color: rgba(255, 255, 255, .8);
            border-radius: .25em;
            box-shadow: 0 0 .25em rgba(0, 0, 0, .25);
            box-sizing: border-box;
            left: 50%;
            padding: 10vmin;
            position: fixed;
            text-align: center;
            top: 50%;
            transform: translate(-50%, -50%);
        }

        h1 {
            font-family: monospace;
        }

        @keyframes slide {
            0% {
                transform: translateX(-25%);
            }

            100% {
                transform: translateX(25%);
            }
        }
    </style>
</head>

<body class="hold-transition login-page">
    <div class="bg"></div>
    <div class="bg bg2"></div>
    <div class="bg bg3"></div>
    </div>
    <div class="login-box">
        <div class="card card-outline card-primary" style="background-color:rgba(255,255,255,0.8)">
            <div class="card-header text-center">
                <b>E-Learning Satpol PP</b>
            </div>
            <div class="card-body">
                <p class="login-box-msg">Login Untuk Akses Website E-Learning Satpol PP Kota Surabaya</p>

                <form method="POST" action="{{ url('loginproses') }}">
                    @csrf

                    <!-- Email -->
                    <div class="input-group mb-3">
                        <input id="username" type=""
                            class="form-control @error('username') is-invalid @enderror" name="username"
                            value="{{ old('username') }}" required autocomplete="username"
                            placeholder="Masukkan Username Anda">
                        <div class="input-group-append">
                            <div class="input-group-text">
                                <span class="fas fa-user"></span>
                            </div>
                        </div>
                        @error('username')
                            <span class="invalid-feedback" role="alert">
                                <strong>{{ $message }}</strong>
                            </span>
                        @enderror
                    </div>

                    <!-- Password -->
                    <div class="input-group mb-3">
                        <input id="password" type="password"
                            class="form-control @error('password') is-invalid @enderror" name="password" required
                            autocomplete="current-password" placeholder="Masukkan Password Anda">
                        <div class="input-group-append">
                            <div class="input-group-text">
                                <span class="fas fa-lock"></span>
                            </div>
                        </div>
                        @error('password')
                            <span class="invalid-feedback" role="alert">
                                <strong>{{ $message }}</strong>
                            </span>
                        @enderror
                    </div>

                    <!-- reCAPTCHA -->
                    <div class="form-group mt-3">
                        {!! NoCaptcha::renderJs() !!}
                        {!! NoCaptcha::display() !!}
                        @error('g-recaptcha-response')
                            <span class="text-danger" role="alert">
                                <strong>{{ $message }}</strong>
                            </span>
                        @enderror
                    </div>

                    <!-- Button -->
                    <div class="row">
                        <div class="col-12">
                            <button type="submit" class="btn btn-primary btn-block">Masuk</button>
                        </div>
                    </div>
                    <!-- Lupa Password -->
                    <div class="row mt-3">
                        <div class="col-12 text-center">
                            <a href="{{ url('lupapassword') }}" class="text-danger">
                                Lupa Password?
                            </a>
                        </div>
                    </div>
                    {{-- register --}}
                    <div class="row mt-3">
                        <div class="col-12 text-center">
                            <a href="{{ url('register') }}" class="text-success">
                                Belum punya akun? Daftar disini
                            </a>
                        </div>
                    </div>

                    <div class="row mt-3">
                        <div class="col-12 text-center">
                            <a href="assets/tata_cara/tata_cara_admin.pdf" download class="text-primary">
                                Tata cara penggunaan website untuk admin
                            </a>
                        </div>
                    </div>
                    <div class="row mt-3">
                        <div class="col-12 text-center">
                            <a href="assets/tata_cara/tata_cara_personel.pdf" download class="text-primary">
                                Tata cara penggunaan website untuk personel
                            </a>
                        </div>
                    </div>
                    <div class="row mt-3">
                        <div class="col-12 text-center">
                            <button type="button" class="btn btn-info btn-sm" data-toggle="modal" data-target="#modalInfoAdmin">
                                <i class="fas fa-info-circle"></i> Info Admin
                            </button>
                        </div>
                    </div>

                </form>
<!-- Modal Info Admin -->
<div class="modal fade" id="modalInfoAdmin" tabindex="-1" role="dialog" aria-labelledby="modalInfoAdminLabel"
    aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered" role="document">
        <div class="modal-content">

            <div class="modal-header bg-primary text-white">
                <h5 class="modal-title" id="modalInfoAdminLabel">
                    <i class="fas fa-user-shield"></i> Informasi Kontak Admin
                </h5>
                <button type="button" class="close text-white" data-dismiss="modal">
                    <span>&times;</span>
                </button>
            </div>

            <div class="modal-body text-center">
                <p class="mb-2"><strong>Admin E-Learning Satpol PP</strong></p>
                <p class="mb-2">
                    <i class="fas fa-phone"></i>
                    <a href="tel:+6281131112112">
                        081131112112
                    </a>
                </p>
                <p class="mb-2">
                    <i class="fas fa-envelope"></i>
                    <a href="mailto:satpolpp@surabaya.go.id">
                        satpolpp@surabaya.go.id
                    </a>
                </p>
                <p class="mb-0">
                    <i class="fab fa-whatsapp text-success"></i>
                    <a href="https://wa.me/6281131112112" target="_blank">
                        Chat via WhatsApp
                    </a>
                </p>
                <p class="text-muted text-sm mb-0">
                    <i class="fas fa-clock"></i>
                    Mohon tidak melakukan spam dan hanya menghubungi admin pada jam kerja
                    <br>
                    <strong>(Senin – Jumat, 08.00 – 16.00 WIB)</strong>
                </p>
            </div>
            <div class="modal-footer justify-content-center">
                <button type="button" class="btn btn-secondary btn-sm" data-dismiss="modal">
                    Tutup
                </button>
            </div>

        </div>
    </div>
</div>

            </div>
        </div>
    </div>

    <!-- Scripts -->
    <script src="assets/plugins/jquery/jquery.min.js"></script>
    <script src="assets/plugins/bootstrap/js/bootstrap.bundle.min.js"></script>
    <script src="assets/dist/js/adminlte.min.js"></script>
</body>

</html>
