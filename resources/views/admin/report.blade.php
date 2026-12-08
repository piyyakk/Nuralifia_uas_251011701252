<style>body{font-family:sans-serif;font-size:12px}table{width:100%;border-collapse:collapse}td,th{border:1px solid #000;padding:6px}</style>
<h2>Laporan Data Produk - Camp Outdoor</h2>
<p>Dicetak: {{ now('Asia/Jakarta')->format('d-m-Y H:i') }} WIB</p>
<table>
    <tr><th>No</th><th>Nama</th><th>Kategori</th><th>Harga/Hari</th><th>Stok</th></tr>
    @foreach($items as $i)
    <tr><td>{{ $loop->iteration }}</td><td>{{ $i->name }}</td><td>{{ $i->category }}</td><td>Rp {{ number_format($i->rent_price, 0, ',', '.') }}</td><td>{{ $i->stock }}</td></tr>
    @endforeach
</table>
