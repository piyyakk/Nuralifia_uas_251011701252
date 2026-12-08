@extends('admin.layout')
@section('content')
<h3>{{ $item->exists ? 'Ubah' : 'Tambah' }} {{ $title }}</h3>
@php($labels = ['title' => 'Judul', 'content' => 'Isi', 'name' => 'Nama', 'category' => 'Kategori', 'rent_price' => 'Harga Sewa', 'stock' => 'Stok', 'description' => 'Deskripsi', 'image' => 'Gambar', 'about' => 'Tentang', 'address' => 'Alamat', 'phone' => 'Telepon', 'email' => 'Email'])
<form method="POST" action="{{ route('crud.save', [$menu, $item->id]) }}" enctype="multipart/form-data" class="card p-4">
    @csrf
    @foreach(array_keys($rules) as $field)
        <label class="form-label">{{ $labels[$field] }}</label>
        @if($field === 'image')
            <input type="file" name="image" class="form-control mb-3" accept="image/*">
        @elseif(in_array($field, ['content', 'description', 'about', 'address']))
            <textarea name="{{ $field }}" rows="3" class="form-control mb-3">{{ old($field, $item->$field) }}</textarea>
        @else
            <input name="{{ $field }}" value="{{ old($field, $item->$field) }}" class="form-control mb-3">
        @endif
    @endforeach
    <div><button class="btn btn-dark">Simpan</button> <a href="{{ route('crud.index', $menu) }}" class="btn btn-secondary">Batal</a></div>
</form>
@endsection
