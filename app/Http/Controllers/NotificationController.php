<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Models\Absence;
use Illuminate\Support\Facades\Auth;

class NotificationController extends Controller
{
    public function getLatestNotifications()
    {
        $user = Auth::user();
        $limit = 5;

        // Ambil data absensi terbaru
        // Opsional: tambahkan ->whereHas('student', function($q) use ($user) { ... }) jika ada filter wali kelas
        $absences = Absence::with(['student.class'])
            ->latest() // Shortcut untuk orderBy('created_at', 'desc')
            ->take($limit)
            ->get();

        $notifications = $absences->map(function ($absence) {
            // Logika penentuan icon
            $icon = 'fas fa-user-check text-success';
            if ($absence->status === 'Terlambat') {
                $icon = 'fas fa-exclamation-triangle text-warning';
            } elseif ($absence->status === 'Alpa') {
                $icon = 'fas fa-times-circle text-danger';
            }

            return [
                'icon'   => $icon,
                'title'  => "**{$absence->student->name}** - {$absence->status}",
                'time'   => $absence->created_at->diffForHumans(),
                'status' => $absence->status,
                'url'    => route('absensi.show', $absence->id), // Tambahkan link detail jika ada
            ];
        });

        return response()->json([
            'count'         => $notifications->count(),
            'notifications' => $notifications
        ]);
    }
}