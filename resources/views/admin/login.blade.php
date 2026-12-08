@extends('admin.layout')
@section('content')
<form method="POST" action="{{ route('login') }}" class="card p-4 mx-auto mt-5" style="max-width:380px">
    @csrf
    <h4>Login Admin</h4>
    <input type="email" name="email" value="{{ old('email') }}" class="form-control my-2" placeholder="Email" required>
    <input type="password" name="password" class="form-control mb-3" placeholder="Password" required>
    <button class="btn btn-dark">Masuk</button>
</form>
@endsection
