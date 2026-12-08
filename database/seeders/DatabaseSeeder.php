<?php

namespace Database\Seeders;

use App\Models\{Article, Gallery, Profile, User};
use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\Hash;

class DatabaseSeeder extends Seeder
{
    public function run(): void
    {
        $this->call(CampGearSeeder::class);

        User::create(['name' => 'Nur Alifia', 'email' => 'admin@campoutdoor.test', 'password' => Hash::make('admin123')]);

        Profile::create([
            'name' => 'Camp Outdoor',
            'about' => 'Camp Outdoor adalah usaha penyewaan perlengkapan camping dan outdoor dengan tarif harian. Kami menyediakan tenda, tas carrier, sleeping bag, matras, alat masak, dan aksesoris pendakian, sehingga kamu bisa berkemah tanpa harus membeli semua perlengkapan sendiri.',
            'address' => 'Jl. Griya Indah Serpong, Gunung Sindur, Bogor',
            'phone' => '0851-6285-7032',
            'email' => 'campoutdoor@example.com',
        ]);

        Article::create(['title' => 'Tips Camping untuk Pemula', 'image' => 'img1.jpg',
            'content' => 'Pilih lokasi yang ramah pemula, yaitu aksesnya mudah serta punya toilet dan sumber air. Cek prakiraan cuaca sebelum berangkat. Pasang tenda sebelum gelap di tanah yang rata, jangan memasak di dalam tenda, dan bawa pulang semua sampahmu.']);
        Article::create(['title' => 'Cara Memilih Tenda', 'image' => 'img2.jpg',
            'content' => 'Pilih tenda sesuai jumlah orang dan sisakan ruang untuk barang. Tenda double layer lebih tahan terhadap embun dan hujan. Sebelum berangkat, cek kelengkapan frame, pasak, dan flysheet.']);
        Article::create(['title' => 'Merawat Sleeping Bag', 'image' => 'img5.jpg',
            'content' => 'Setelah dipakai, angin-anginkan sleeping bag sampai benar-benar kering. Simpan di tempat yang tidak lembap supaya tidak berbau dan berjamur.']);

        Gallery::create(['title' => 'Tenda Dome', 'image' => 'img2.jpg']);
        Gallery::create(['title' => 'Carrier 60 Liter', 'image' => 'img3.jpg']);
        Gallery::create(['title' => 'Kompor Portable', 'image' => 'img7.jpg']);
        Gallery::create(['title' => 'Headlamp LED', 'image' => 'img9.jpg']);
    }
}