<?php

namespace App\Http\Controllers;

use App\Models\User;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Facades\Storage;

class InstrukturController extends Controller
{
    public function index()
    {
        $instrukturs = User::where('role', 'Instruktur')->get();
        $title = "Instruktur";

        return view('instruktur', compact('instrukturs', 'title'));
    }

    public function store(Request $request)
    {
        $request->validate([
            'nip' => 'required|string|max:255',
            'email' => 'required|string|email|max:255|unique:users,email',
            'username' => 'required|string|unique:users,username',
            'password' => 'required|string|min:3',
        ]);

        // Simpan user
        $user = User::create([
            'username' => $request->username,
            'email' => $request->email,
            'nip' => $request->nip,
            'password' => Hash::make($request->password),
            'role' => 'Instruktur',
            'status' => 'Aktif',
        ]);
        return redirect()->route('instruktur.index')->with('message', 'Instruktur berhasil ditambahkan!');
    }

    public function update(Request $request, $id)
    {
        $instruktur = User::findOrFail($id);

        $rules = [
            'nip' => 'required|string|max:255',
            'email' => 'required|string|email|max:255|unique:users,email,' . $instruktur->id,
            'username' => 'required|string',
        ];

        // Kalau user sedang mengedit dirinya sendiri dan mengisi password lama → cek password lama & validasi password baru
        if ($request->filled('passwordlama')) {
            if (!Hash::check($request->passwordlama, $instruktur->password)) {
                return back()
                    ->withErrors(['passwordlama' => 'Password lama tidak sesuai.'])
                    ->withInput();
            }

            $rules['password'] = 'required|string|min:3|confirmed';
        }

        $request->validate($rules);

        // Update data
        $instruktur->update([
            'nip' => $request->nip,
            'username' => $request->username,
            'email' => $request->email,
            'password' => $request->filled('password')
                ? Hash::make($request->password)
                : $instruktur->password,
        ]);

        return redirect()
            ->route('instruktur.index')
            ->with('message', 'Instruktur berhasil diperbarui!');
    }


    public function destroy($id)
    {
        $instruktur = User::findOrFail($id);

        $instruktur->delete();

        return redirect()->route('instruktur.index')->with('message', 'Instruktur berhasil dihapus!');
    }
}
