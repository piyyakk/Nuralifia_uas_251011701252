<?php

namespace App\Http\Controllers;

use App\Models\{Article, CampGear, Gallery, Profile};
use Barryvdh\DomPDF\Facade\Pdf;
use Illuminate\Http\Request;

class AdminController extends Controller
{
    // Satu controller untuk 4 menu CRUD: [judul, model, kolom => aturan validasi]
    private array $menus = [
        'artikel' => ['Artikel', Article::class, ['title' => 'required|max:150', 'content' => 'required', 'image' => 'image']],
        'produk' => ['Produk', CampGear::class, ['name' => 'required|max:100', 'category' => 'required|max:50', 'rent_price' => 'required|integer|min:0', 'stock' => 'required|integer|min:0', 'description' => 'required', 'image' => 'image']],
        'galeri' => ['Galeri', Gallery::class, ['title' => 'required|max:100', 'image' => 'image']],
        'profil' => ['Profil Perusahaan', Profile::class, ['name' => 'required|max:100', 'about' => 'required', 'address' => 'required', 'phone' => 'required|max:20', 'email' => 'required|email']],
    ];

    private function menu(string $key): array
    {
        abort_unless(isset($this->menus[$key]), 404);
        return $this->menus[$key];
    }

    public function dashboard()
    {
        $totals = [];
        foreach ($this->menus as $key => [$title, $model]) {
            $totals[$key] = [$title, $model::count()];
        }
        return view('admin.dashboard', compact('totals'));
    }

    public function index(string $menu)
    {
        [$title, $model, $rules] = $this->menu($menu);
        $items = $model::orderByDesc('id')->get();
        return view('admin.index', compact('menu', 'title', 'rules', 'items'));
    }

    public function form(string $menu, $id = null)
    {
        [$title, $model, $rules] = $this->menu($menu);
        $item = $id ? $model::findOrFail($id) : new $model;
        return view('admin.form', compact('menu', 'title', 'rules', 'item'));
    }

    public function save(Request $request, string $menu, $id = null)
    {
        [, $model, $rules] = $this->menu($menu);
        $item = $id ? $model::findOrFail($id) : new $model;

        if (isset($rules['image'])) {
            $rules['image'] = ($id ? 'nullable' : 'required') . '|image|mimes:jpg,jpeg,png|max:2048';
        }
        $data = $request->validate($rules);

        if ($request->hasFile('image')) {
            $file = $request->file('image');
            $data['image'] = 'up_' . uniqid() . '.' . $file->extension();
            $file->move(public_path('assets/images'), $data['image']);
            $this->deleteImage($item->image);
        } else {
            unset($data['image']);
        }

        $item->fill($data)->save();
        return redirect()->route('crud.index', $menu)->with('success', 'Data berhasil disimpan.');
    }

    public function destroy(string $menu, $id)
    {
        [, $model] = $this->menu($menu);
        $item = $model::findOrFail($id);
        $this->deleteImage($item->image);
        $item->delete();
        return back()->with('success', 'Data berhasil dihapus.');
    }

    // Hanya hapus file hasil upload, gambar bawaan seeder tetap aman
    private function deleteImage(?string $name): void
    {
        if ($name && str_starts_with($name, 'up_') && is_file($path = public_path("assets/images/$name"))) {
            unlink($path);
        }
    }

    public function report()
    {
        $items = CampGear::orderBy('category')->get();
        return Pdf::loadView('admin.report', compact('items'))->download('laporan-produk.pdf');
    }
}
