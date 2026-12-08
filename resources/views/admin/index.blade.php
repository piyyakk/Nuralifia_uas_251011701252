@extends('admin.layout')
@section('content')
<h3>Data {{ $title }}</h3>
<a href="{{ route('crud.form', $menu) }}" class="btn btn-dark mb-3">Tambah Data</a>
@if($menu === 'produk')<a href="{{ route('report') }}" class="btn btn-danger mb-3">Cetak PDF</a>@endif
<div class="table-responsive">
<table class="table table-bordered bg-white align-middle">
    <tr><th>No</th><th>Nama / Judul</th>@isset($rules['image'])<th>Gambar</th>@endisset<th>Aksi</th></tr>
    @forelse($items as $item)
    <tr>
        <td>{{ $loop->iteration }}</td>
        <td>{{ $item->title ?? $item->name }}</td>
        @isset($rules['image'])<td><img src="{{ asset('assets/images/'.$item->image) }}" width="80" alt=""></td>@endisset
        <td>
            <a href="{{ route('crud.form', [$menu, $item->id]) }}" class="btn btn-warning btn-sm">Ubah</a>
            <form method="POST" action="{{ route('crud.destroy', [$menu, $item->id]) }}" class="d-inline" onsubmit="return confirm('Hapus data ini?')">
                @csrf @method('DELETE')<button class="btn btn-danger btn-sm">Hapus</button>
            </form>
        </td>
    </tr>
    @empty
    <tr><td colspan="4" class="text-center">Belum ada data</td></tr>
    @endforelse
</table>
</div>
@endsection
