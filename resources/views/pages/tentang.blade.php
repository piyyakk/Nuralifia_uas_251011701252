@extends('layouts.app')
@section('title', 'Tentang Kami')
@section('content')
<div class="container py-5">
    @if($profile)
        <h2>{{ $profile->name }}</h2>
        <p>{{ $profile->about }}</p>
        <p class="text-secondary">{{ $profile->address }} | {{ $profile->phone }} | {{ $profile->email }}</p>
    @endif
    @foreach(['Artikel' => $articles, 'Galeri' => $galleries] as $heading => $list)
        <h3 class="mt-4">{{ $heading }}</h3>
        <div class="row g-3">
            @foreach($list as $row)
            <div class="col-md-4"><div class="card h-100">
                <img src="{{ asset('assets/images/'.$row->image) }}" class="card-img-top" style="height:200px;object-fit:cover" alt="{{ $row->title }}">
                <div class="card-body"><h5>{{ $row->title }}</h5><p class="mb-0">{{ $row->content }}</p></div>
            </div></div>
            @endforeach
        </div>
    @endforeach
</div>
@endsection
