@extends('admin.layout')
@section('content')
<h3>Halo, {{ session('admin_name') }}</h3>
<div class="row g-3 my-2">
    @foreach($totals as $key => [$title, $total])
    <div class="col-6 col-md-3"><div class="card p-3">
        <div>{{ $title }}</div><h2>{{ $total }}</h2>
        <a href="{{ route('crud.index', $key) }}" class="btn btn-sm btn-dark">Kelola</a>
    </div></div>
    @endforeach
</div>
<a href="{{ route('report') }}" class="btn btn-danger">Cetak Laporan Produk (PDF)</a>
@endsection
