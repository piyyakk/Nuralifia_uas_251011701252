<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Admin Camp Outdoor</title>
    <link rel="stylesheet" href="{{ asset('Bootstrap/css/bootstrap.min.css') }}">
</head>
<body class="bg-light">
@if(session('admin_id'))
<nav class="navbar bg-dark" data-bs-theme="dark">
    <div class="container justify-content-start gap-3 flex-wrap">
        <a class="navbar-brand" href="{{ route('dashboard') }}">Dashboard</a>
        @foreach(['artikel' => 'Artikel', 'produk' => 'Produk', 'galeri' => 'Galeri', 'profil' => 'Profil'] as $k => $v)
            <a class="nav-link text-white" href="{{ route('crud.index', $k) }}">{{ $v }}</a>
        @endforeach
        <form method="POST" action="{{ route('logout') }}" class="ms-auto">@csrf<button class="btn btn-outline-light btn-sm">Logout</button></form>
    </div>
</nav>
@endif
<div class="container py-4">
    @foreach(['success' => 'success', 'error' => 'danger'] as $key => $color)
        @if(session($key))<div class="alert alert-{{ $color }}">{{ session($key) }}</div>@endif
    @endforeach
    @if($errors->any())<div class="alert alert-danger">@foreach($errors->all() as $e)<div>{{ $e }}</div>@endforeach</div>@endif
    @yield('content')
</div>
</body>
</html>
