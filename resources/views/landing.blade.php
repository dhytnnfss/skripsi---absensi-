<!DOCTYPE html>
<html lang="id" class="scroll-smooth">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    
    {{-- LOGIKA PENGAMBILAN SETTINGS --}}
    @php
        use Illuminate\Support\Facades\Storage;
        
        $settings = $settings ?? \App\Models\Setting::pluck('value', 'key')->toArray(); 
        $schoolName = $settings['school_name'] ?? 'E-Absensi Siswa';
        $schoolLogoPath = $settings['school_logo'] ?? null;
        
        $defaultLogo = asset('images/default_logo.png'); 
        $finalLogo = ($schoolLogoPath && Storage::disk('public')->exists($schoolLogoPath)) ? asset('storage/' . $schoolLogoPath) : $defaultLogo;
    @endphp
    
    <title>{{ $schoolName }}</title>
    <link rel="icon" type="image/png" href="{{ $finalLogo }}">

    {{-- Fonts & Icons --}}
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    
    {{-- Styles & Scripts --}}
    @vite(['resources/css/app.css', 'resources/js/app.js'])
    
    <style>
        body { font-family: 'Plus Jakarta Sans', sans-serif; }
        
        .scrolled-nav {
            background-color: rgba(255, 255, 255, 0.9);
            backdrop-filter: blur(10px);
            box-shadow: 0 4px 20px rgba(0,0,0,0.05);
            padding-top: 0.5rem;
            padding-bottom: 0.5rem;
        }

        .bg-pattern {
            background-image: url("data:image/svg+xml,%3Csvg width='60' height='60' viewBox='0 0 60 60' xmlns='http://www.w3.org/2000/svg'%3E%3Cg fill='none' fill-rule='evenodd'%3E%3Cg fill='%236366f1' fill-opacity='0.05'%3E%3Cpath d='M36 34v-4h-2v4h-4v2h4v4h2v-4h4v-2h-4zm0-30V0h-2v4h-4v2h4v4h2V6h4V4h-4zM6 34v-4H4v4H0v2h4v4h2v-4h4v-2H6zM6 4V0H4v4H0v2h4v4h2V6h4V4H6z'/%3E%3C/g%3E%3C/g%3E%3C/svg%3E");
        }

        .hero-gradient {
            background: linear-gradient(135deg, #ffffff 0%, #f0f4ff 100%);
        }

        /* ANIMASI */
        @keyframes float {
            0% { transform: translateY(0px); }
            50% { transform: translateY(-15px); }
            100% { transform: translateY(0px); }
        }
        .animate-float { animation: float 4s ease-in-out infinite; }
    </style>
</head>

<body class="antialiased text-slate-800 bg-white overflow-x-hidden bg-pattern"
     x-data="{ scrolled: false, activeSection: 'home' }" @scroll.window="scrolled = (window.pageYOffset > 20)">

{{-- LOADER --}}
@include('layouts.partials.loader')

        {{-- NAVBAR DENGAN DETEKSI HALAMAN AKTIF --}}
<nav :class="{ 'scrolled-nav py-3': scrolled, 'py-6': !scrolled }" 
     class="fixed top-0 w-full z-50 transition-all duration-300"
     x-init="
        const observer = new IntersectionObserver((entries) => {
            entries.forEach(entry => {
                if (entry.isIntersecting) activeSection = entry.target.id;
            });
        }, { threshold: 0.5 });
        document.querySelectorAll('section[id]').forEach(section => observer.observe(section));
     ">
    <div class="container mx-auto px-6 lg:px-12">
        <div class="flex items-center justify-between">
            {{-- Logo --}}
            <a href="#" @click="activeSection = 'home'" class="flex items-center gap-3 group">
                <div class="bg-indigo-600 p-2 rounded-xl group-hover:rotate-12 transition-transform shadow-lg shadow-indigo-200">
                   <img src="{{ $finalLogo }}" class="w-8 h-8 object-contain bg-white rounded-lg p-0.5">
                </div>
                <div>
                    <span class="block text-xl font-extrabold text-slate-900 tracking-tight leading-none">{{ $schoolName }}</span>
                    <span class="text-[9px] font-bold text-indigo-500 tracking-[0.2em] uppercase">Sistem Absensi Digital</span>
                </div>
            </a>

            {{-- Desktop Menu Interaktif --}}
            <div class="hidden md:flex items-center space-x-2">
                {{-- Beranda --}}
                <a href="#" 
                   @click="activeSection = 'home'"
                   :class="activeSection === 'home' ? 'text-indigo-600 bg-indigo-50' : 'text-slate-600 hover:text-indigo-600 hover:bg-slate-50'"
                   class="group flex items-center gap-2 px-5 py-2.5 text-sm font-bold rounded-2xl transition-all duration-300">
                    <i class="fas fa-home-alt text-base transition-transform group-hover:scale-110" :class="activeSection === 'home' ? 'opacity-100' : 'opacity-40'"></i>
                    <span>Beranda</span>
                </a>

                {{-- Tentang Kami --}}
                <a href="#tentang" 
                   @click="activeSection = 'tentang'"
                   :class="activeSection === 'tentang' ? 'text-indigo-600 bg-indigo-50' : 'text-slate-600 hover:text-indigo-600 hover:bg-slate-50'"
                   class="group flex items-center gap-2 px-5 py-2.5 text-sm font-bold rounded-2xl transition-all duration-300">
                    <i class="fas fa-layer-group text-base transition-transform group-hover:scale-110" :class="activeSection === 'tentang' ? 'opacity-100' : 'opacity-40'"></i>
                    <span>Tentang Kami</span>
                </a>

                {{-- Fitur --}}
                <a href="#fitur" 
                   @click="activeSection = 'fitur'"
                   :class="activeSection === 'fitur' ? 'text-indigo-600 bg-indigo-50' : 'text-slate-600 hover:text-indigo-600 hover:bg-slate-50'"
                   class="group flex items-center gap-2 px-5 py-2.5 text-sm font-bold rounded-2xl transition-all duration-300">
                    <i class="fas fa-rocket text-base transition-transform group-hover:scale-110" :class="activeSection === 'fitur' ? 'opacity-100' : 'opacity-40'"></i>
                    <span>Fitur</span>
                </a>

                <div class="h-8 w-[1px] bg-slate-100 mx-4"></div>

                @auth
                    <a href="{{ route('dashboard') }}" class="px-7 py-3 text-sm font-bold text-white bg-indigo-600 rounded-2xl hover:bg-indigo-700 shadow-lg shadow-indigo-200 transition-all transform hover:-translate-y-1 active:scale-95">
                        <i class="fas fa-grid-2 mr-2"></i> Dashboard
                    </a>
                @else
                    <a href="{{ route('login') }}" class="px-8 py-3 text-sm font-bold text-white bg-indigo-600 rounded-2xl hover:bg-indigo-700 shadow-lg shadow-indigo-100 transition-all transform hover:-translate-y-1 active:scale-95">
                        <i class="fas fa-sign-in-alt mr-2"></i> Masuk
                    </a>
                @endauth
            </div>
        </div>
    </div>
</nav>

{{-- HERO SECTION --}}
<section id="home" class="relative pt-32 pb-20 lg:pt-48 lg:pb-32 hero-gradient">
    <div class="container mx-auto px-6 lg:px-12 relative z-10">
        <div class="grid lg:grid-cols-2 gap-16 items-center">
            
            {{-- Konten Kiri --}}
            <div class="text-left">
                <div class="inline-flex items-center gap-2 bg-indigo-50 border border-indigo-100 text-indigo-600 px-4 py-2 rounded-full text-xs font-bold mb-6">
                    <span class="relative flex h-2 w-2">
                        <span class="animate-ping absolute inline-flex h-full w-full rounded-full bg-indigo-400 opacity-75"></span>
                        <span class="relative inline-flex rounded-full h-2 w-2 bg-indigo-500"></span>
                    </span>
                    E-ABSENSI
                </div>
                <h1 class="text-5xl lg:text-6xl font-extrabold text-slate-900 mb-6 leading-[1.1]">
                    ABSENSI SISWA <br>
                    <span class="text-indigo-600">MI Nurul Amin</span>
                </h1>
                <p class="text-lg text-slate-500 mb-10 max-w-lg leading-relaxed">
                    Mewujudkan transparansi kehadiran siswa melalui integrasi sistem QR Code dan layanan pesan otomatis demi efisiensi komunikasi antara sekolah dan orang tua.
                </p>
                <div class="flex flex-wrap gap-4">
                    <a href="{{ route('login') }}" class="inline-flex items-center justify-center px-6 py-3 border-2 border-[#5a56e0] text-[#5a56e0] rounded-xl font-medium hover:bg-[#5a56e0] hover:text-white transition-all duration-300 active:scale-95 group">
                        <i class="fas fa-qrcode mr-3 text-[#5a56e0] group-hover:text-white"></i>
                         Mulai Presensi
                    </a>
                    <a href="#fitur" class="inline-flex items-center justify-center px-6 py-3 border-2 border-[#5a56e0] text-[#5a56e0] rounded-xl font-medium hover:bg-[#5a56e0] hover:text-white transition-all duration-300 active:scale-95 group">
                        Pelajari Fitur
                    </a>
                </div>
            </div>
                    {{-- Visual Kanan --}}
            <div class="relative hidden lg:block">
                <div class="animate-float relative z-20">
                    {{-- Bingkai Putih Clean ala Apple/Tablet --}}
                    <div class="bg-white p-3 rounded-[2.5rem] shadow-2xl border border-slate-100">
                        {{-- Pembungkus Gambar Biar Lengkungannya Rapi --}}
                        <div class="rounded-[2rem] overflow-hidden bg-indigo-50">
                            <img src="{{ asset('images/ilustrasi-sekolah.png') }}" 
                                 class="w-full max-w-lg mx-auto object-cover hover:scale-105 transition-transform duration-700" 
                                 alt="Ilustrasi Absensi Siswa">
                        </div>
                    </div>
                </div>
                {{-- Decorative blobs --}}
                <div class="absolute top-1/2 left-1/2 -translate-x-1/2 -translate-y-1/2 w-80 h-80 bg-indigo-400 rounded-full blur-[100px] opacity-20 -z-10"></div>
            </div>

                        </div>
                    </div>
                </div>
                {{-- Decorative blobs --}}
                <div class="absolute top-1/2 left-1/2 -translate-x-1/2 -translate-y-1/2 w-80 h-80 bg-indigo-400 rounded-full blur-[100px] opacity-20 -z-10"></div>
            </div>
</section>

{{-- SECTION: TENTANG KAMI (DENGAN SLIDER MODERN) --}}
<section id="tentang" class="relative pt-32 pb-20 lg:pt-48 lg:pb-32 hero-gradient">
    <div class="container mx-auto px-6 lg:px-12">
        
        {{-- Header Section (Rapi & Center) --}}
        <div class="max-w-3xl mx-auto text-center mb-16" data-aos="fade-up">
            <div class="inline-flex items-center gap-2 bg-indigo-50 border border-indigo-100 text-indigo-600 px-4 py-2 rounded-full text-[10px] font-extrabold mb-6 tracking-widest uppercase">
                <i class="fas fa-heart text-[8px]"></i>
                Mengenal Kami
            </div>
            <h2 class="text-4xl lg:text-5xl font-extrabold text-slate-900 mb-6 tracking-tight leading-tight">
                Lebih Dekat dengan <br> 
                <span class="text-transparent bg-clip-text bg-gradient-to-r from-indigo-600 to-blue-500">
                    Sistem E-Absensi
                </span>
            </h2>
        </div>

            {{-- Tentang Slider Container (VERSI ULTRA CLEAN & SUBTLE SHADOW) --}}
<div x-data="{ 
        aboutActive: 0, 
        total: 3
    }" 
    x-init="setInterval(() => { aboutActive = (aboutActive + 1) % total }, 5000)"
    class="relative max-w-6xl mx-auto px-4">
    
    <div class="relative overflow-hidden">
        <div class="flex transition-transform duration-1000 ease-in-out" 
             :style="`transform: translateX(-${aboutActive * 100}%)`"
             style="width: 100%;">
            
            {{-- Slide 1: Visi Digitalisasi --}}
            <div class="w-full flex-shrink-0 px-4">
                <div class="flex flex-col lg:flex-row items-center gap-12 lg:gap-20">
                    
                    {{-- Grid Persegi Panjang dengan Shadow Hampir Transparan --}}
                    <div class="lg:w-[50%] relative group">
                        {{-- Lapisan Glow dibuat sangat kecil (inset-10) dan tipis (opacity-5) --}}
                        <div class="absolute inset-10 bg-indigo-500/5 rounded-[3rem] blur-2xl group-hover:bg-indigo-500/10 transition-all duration-700"></div>
                        
                        {{-- Frame Putih dengan shadow-sm (sangat halus) --}}
                        <div class="relative p-5 bg-white rounded-[3rem] border border-slate-100 shadow-sm animate-float">
                            <div class="rounded-[2.2rem] overflow-hidden bg-slate-50 border border-slate-50">
                                <img src="{{ asset('images/visi-sekolah.png') }}" class="w-full aspect-video object-cover hover:scale-105 transition-transform duration-1000" alt="Visi">
                            </div>
                        </div>
                    </div>
                    
                    <div class="lg:w-[50%]">
                        <h3 class="text-3xl font-extrabold text-slate-900 mb-6">Misi Digitalisasi Madrasah</h3>
                        <p class="text-slate-500 text-lg leading-relaxed mb-8">
                            Kami hadir untuk membawa perubahan nyata dalam manajemen sekolah melalui teknologi tepat guna bagi seluruh civitas akademika {{ $schoolName }}.
                        </p>
                        <div class="flex items-center gap-4 p-5 bg-white rounded-2xl border border-slate-100 shadow-[0_2px_10px_rgba(0,0,0,0.02)]">
                            <div class="bg-indigo-600 text-white w-12 h-12 flex items-center justify-center rounded-xl">
                                <i class="fas fa-lightbulb"></i>
                            </div>
                            <div>
                                <h4 class="font-bold text-slate-900 text-sm">Inovasi Berkelanjutan</h4>
                                <p class="text-xs text-slate-500">Update teknologi berkala untuk Madrasah.</p>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            {{-- Slide 2: Keamanan Data --}}
            <div class="w-full flex-shrink-0 px-4">
                <div class="flex flex-col lg:flex-row-reverse items-center gap-12 lg:gap-20">
                    <div class="lg:w-[50%] relative group">
                        <div class="absolute inset-10 bg-blue-500/5 rounded-[3rem] blur-2xl group-hover:bg-blue-500/10 transition-all duration-700"></div>
                        <div class="relative p-5 bg-white rounded-[3rem] border border-slate-100 shadow-sm animate-float">
                            <div class="rounded-[2.2rem] overflow-hidden bg-slate-50 border border-slate-50">
                                <img src="{{ asset('images/keamanan-data.png') }}" class="w-full aspect-video object-cover hover:scale-105 transition-transform duration-1000" alt="Keamanan">
                            </div>
                        </div>
                    </div>
                    <div class="lg:w-[50%]">
                        <h3 class="text-3xl font-extrabold text-slate-900 mb-6">Prioritas Keamanan Data</h3>
                        <p class="text-slate-500 text-lg leading-relaxed mb-8">
                            Sistem database yang aman menjamin tidak ada manipulasi data absensi, menjaga integritas informasi di MI Nurul Amin.
                        </p>
                        <div class="flex items-center gap-4 p-5 bg-white rounded-2xl border border-slate-100 shadow-[0_2px_10px_rgba(0,0,0,0.02)]">
                            <div class="bg-blue-600 text-white w-12 h-12 flex items-center justify-center rounded-xl">
                                <i class="fas fa-shield-check"></i>
                            </div>
                            <div>
                                <h4 class="font-bold text-slate-900 text-sm">Data Terproteksi</h4>
                                <p class="text-xs text-slate-500">Privasi adalah prioritas utama kami.</p>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            {{-- Slide 3: Kemitraan --}}
            <div class="w-full flex-shrink-0 px-4">
                <div class="flex flex-col lg:flex-row items-center gap-12 lg:gap-20">
                    <div class="lg:w-[50%] relative group">
                        <div class="absolute inset-10 bg-green-500/5 rounded-[3rem] blur-2xl group-hover:bg-green-500/10 transition-all duration-700"></div>
                        <div class="relative p-5 bg-white rounded-[3rem] border border-slate-100 shadow-sm animate-float">
                            <div class="rounded-[2.2rem] overflow-hidden bg-slate-50 border border-slate-50">
                                <img src="{{ asset('images/parents-gambar.png') }}" class="w-full aspect-video object-cover hover:scale-105 transition-transform duration-1000" alt="Kemitraan">
                            </div>
                        </div>
                    </div>
                    <div class="lg:w-[50%]">
                        <h3 class="text-3xl font-extrabold text-slate-900 mb-6">Membangun Kepercayaan</h3>
                        <p class="text-slate-500 text-lg leading-relaxed mb-8">
                            Transparansi laporan real-time memperkuat sinergi antara madrasah dan wali murid demi kesuksesan siswa.
                        </p>
                        <div class="flex items-center gap-4 p-5 bg-white rounded-2xl border border-slate-100 shadow-[0_2px_10px_rgba(0,0,0,0.02)]">
                            <div class="bg-green-600 text-white w-12 h-12 flex items-center justify-center rounded-xl">
                                <i class="fas fa-users"></i>
                            </div>
                            <div>
                                <h4 class="font-bold text-slate-900 text-sm">Komunitas Solid</h4>
                                <p class="text-xs text-slate-500">Sinergi sekolah dan orang tua.</p>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

        </div>
    </div>

    {{-- Navigasi (Bersih & Rapi) --}}
    <div class="flex justify-between items-center mt-12 px-6">
        <div class="flex gap-2">
            <template x-for="i in [0, 1, 2]" :key="i">
                <div @click="aboutActive = i" 
                     :class="aboutActive === i ? 'w-10 bg-indigo-600' : 'w-2 bg-slate-200'"
                     class="h-2 rounded-full cursor-pointer transition-all duration-500"></div>
            </template>
        </div>
        <div class="flex gap-2">
            <button @click="aboutActive = aboutActive === 0 ? 2 : aboutActive - 1" class="w-10 h-10 rounded-lg bg-white flex items-center justify-center text-slate-400 hover:text-indigo-600 border border-slate-100 shadow-sm transition-all active:scale-90">
                <i class="fas fa-chevron-left text-xs"></i>
            </button>
            <button @click="aboutActive = aboutActive === 2 ? 0 : aboutActive + 1" class="w-10 h-10 rounded-lg bg-white flex items-center justify-center text-slate-400 hover:text-indigo-600 border border-slate-100 shadow-sm transition-all active:scale-90">
                <i class="fas fa-chevron-right text-xs"></i>
            </button>
        </div>
    </div>
</div>
           
</section>

{{-- SECTION: FITUR (DENGAN SLIDER INTERAKTIF) --}}
<section id="fitur" class="py-24 bg-slate-50 overflow-hidden">
    <div class="container mx-auto px-6 lg:px-12">
            {{-- Header Section (SUDAH RAPI & CENTER) --}}
        <div class="max-w-3xl mx-auto text-center mb-16" data-aos="fade-up">
            {{-- Badge Keunggulan --}}
            <div class="inline-flex items-center gap-2 bg-indigo-50 border border-indigo-100 text-indigo-600 px-4 py-2 rounded-full text-[10px] font-extrabold mb-6 tracking-widest uppercase">
                <i class="fas fa-star text-[8px]"></i>
                Keunggulan Sistem
            </div>

            {{-- Judul Utama --}}
            <h2 class="text-4xl lg:text-5xl font-extrabold text-slate-900 mb-6 tracking-tight leading-tight">
                Fitur Utama <br> 
                <span class="text-transparent bg-clip-text bg-gradient-to-r from-indigo-600 to-blue-500">
                    Digitalisasi Madrasah
                </span>
            </h2>

            {{-- Deskripsi Tengah --}}
            <p class="text-slate-500 text-lg leading-relaxed max-w-2xl mx-auto">
                Sistem yang dirancang khusus untuk memenuhi kebutuhan sekolah modern dengan fokus utama pada kemudahan penggunaan, kecepatan akses, serta akurasi data yang terintegrasi secara real-time.
            </p>
        </div>

        {{-- Slider Container --}}
        <div x-data="{ 
                active: 0, 
                loop() {
                    setInterval(() => { this.active = this.active === 2 ? 0 : this.active + 1 }, 5000)
                } 
            }" 
            x-init="loop()"
            class="relative">
            
            {{-- Bagian Kartu Fitur --}}
            <div class="relative overflow-hidden">
                <div class="flex transition-transform duration-700 ease-out" 
                     :style="`transform: translateX(-${active * 100}%)`"
                     style="width: 100%;">
                    
                    {{-- Fitur 1: QR Code --}}
                    <div class="w-full flex-shrink-0 px-2">
                        <div class="bg-white p-10 rounded-[3rem] shadow-xl border border-slate-100 flex flex-col lg:flex-row items-center gap-12">
                            <div class="lg:w-1/2">
                                <div class="bg-indigo-100 w-16 h-16 flex items-center justify-center rounded-2xl text-indigo-600 mb-8 shadow-lg shadow-indigo-100">
                                    <i class="fas fa-qrcode text-3xl"></i>
                                </div>
                                <h3 class="text-3xl font-extrabold text-slate-900 mb-6">Presensi Cepat via QR Code</h3>
                                <p class="text-slate-500 text-lg leading-relaxed mb-8">Siswa hanya perlu melakukan scan kartu pelajar atau aplikasi di depan perangkat sekolah. Proses kurang dari 1 detik!</p>
                                <ul class="space-y-3 text-slate-600 font-semibold">
                                    <li class="flex items-center gap-3"><i class="fas fa-check-circle text-green-500"></i> Akurasi Waktu Real-time</li>
                                    <li class="flex items-center gap-3"><i class="fas fa-check-circle text-green-500"></i> Mencegah Penitipan Absen</li>
                                </ul>
                            </div>
                            <div class="lg:w-1/2 bg-indigo-50 rounded-[2.5rem] p-8 flex justify-center">
                                <img src="{{ asset('images/fitur-qr.png') }}" class="w-full max-w-xs animate-float" alt="QR Code Feature">
                            </div>
                        </div>
                    </div>

                    {{-- Fitur 2: WhatsApp --}}
                    <div class="w-full flex-shrink-0 px-2">
                        <div class="bg-white p-10 rounded-[3rem] shadow-xl border border-slate-100 flex flex-col lg:flex-row items-center gap-12">
                            <div class="lg:w-1/2">
                                <div class="bg-blue-100 w-16 h-16 flex items-center justify-center rounded-2xl text-green-600 mb-8 shadow-lg shadow-green-100">
                                    <i class="fab fa-whatsapp text-3xl"></i>
                                </div>
                                <h3 class="text-3xl font-extrabold text-slate-900 mb-6">Notifikasi WhatsApp Orang Tua</h3>
                                <p class="text-slate-500 text-lg leading-relaxed mb-8">Setiap siswa yang absen akan otomatis mengirimkan pesan ke nomor WhatsApp orang tua sebagai bentuk laporan kehadiran.</p>
                                <ul class="space-y-3 text-slate-600 font-semibold">
                                    <li class="flex items-center gap-3"><i class="fas fa-check-circle text-green-500"></i> Monitoring Jarak Jauh</li>
                                    <li class="flex items-center gap-3"><i class="fas fa-check-circle text-green-500"></i> Ketenangan Pikiran Wali Murid</li>
                                </ul>
                            </div>
                            <div class="lg:w-1/2 bg-green-50 rounded-[2.5rem] p-8 flex justify-center">
                                <img src="{{ asset('images/fitur-notif.png') }}" class="w-full max-w-xs animate-float" alt="WhatsApp Notification">
                            </div>
                        </div>
                    </div>

                    {{-- Fitur 3: Rekap Laporan --}}
                    <div class="w-full flex-shrink-0 px-2">
                        <div class="bg-white p-10 rounded-[3rem] shadow-xl border border-slate-100 flex flex-col lg:flex-row items-center gap-12">
                            <div class="lg:w-1/2">
                                <div class="bg-blue-100 w-16 h-16 flex items-center justify-center rounded-2xl text-orange-600 mb-8 shadow-lg shadow-orange-100">
                                    <i class="fas fa-chart-line text-3xl"></i>
                                </div>
                                <h3 class="text-3xl font-extrabold text-slate-900 mb-6">Rekap Laporan Otomatis</h3>
                                <p class="text-slate-500 text-lg leading-relaxed mb-8">Admin dan Guru tidak perlu lagi merekap manual. Semua data tersimpan rapi dan bisa diunduh dalam format PDF/Excel.</p>
                                <ul class="space-y-3 text-slate-600 font-semibold">
                                    <li class="flex items-center gap-3"><i class="fas fa-check-circle text-green-500"></i> Hemat Waktu Administrasi</li>
                                    <li class="flex items-center gap-3"><i class="fas fa-check-circle text-green-500"></i> Data Akurat Tanpa Manipulasi</li>
                                </ul>
                            </div>
                            <div class="lg:w-1/2 bg-blue-50 rounded-[2.5rem] p-8 flex justify-center">
                                <img src="{{ asset('images/fitur-rekap.png') }}" class="w-full max-w-xs animate-float" alt="Reporting Feature">
                            </div>
                        </div> 
                    </div>

                </div>
            </div>

            {{-- Navigasi Slider (Tombol Panah) --}}
            <div class="flex justify-center items-center gap-6 mt-12">
                <button @click="active = active === 0 ? 2 : active - 1" class="w-14 h-14 rounded-2xl bg-white shadow-lg flex items-center justify-center text-slate-400 hover:text-indigo-600 hover:shadow-indigo-100 transition-all active:scale-90 border border-slate-100">
                    <i class="fas fa-arrow-left"></i>
                </button>
                
                {{-- Indikator Titik --}}
                <div class="flex gap-3">
                    <template x-for="i in [0, 1, 2]" :key="i">
                        <button @click="active = i" 
                                :class="active === i ? 'w-10 bg-indigo-600' : 'w-3 bg-slate-200'"
                                class="h-3 rounded-full transition-all duration-300"></button>
                    </template>
                </div>

                <button @click="active = active === 2 ? 0 : active + 1" class="w-14 h-14 rounded-2xl bg-white shadow-lg flex items-center justify-center text-slate-400 hover:text-indigo-600 hover:shadow-indigo-100 transition-all active:scale-90 border border-slate-100">
                    <i class="fas fa-arrow-right"></i>
                </button>
            </div>
        </div>
    </div>
</section>

{{-- FOOTER --}}
<footer class="bg-slate-900 py-16 text-white">
    <div class="container mx-auto px-6">
        <div class="grid md:grid-cols-2 justify-between items-center gap-8">
            <div class="text-center md:text-left">
                <h3 class="text-2xl font-bold mb-2">{{ $schoolName }}</h3>
                <p class="text-slate-400 text-sm mb-4">Digitalisasi Absensi Madrasah Modern Indonesia</p>
                
                {{-- Menampilkan Alamat & Kontak --}}
                <div class="space-y-2 text-xs text-slate-500">
                    @if(!empty($settings['school_address']))
                        <p><i class="fas fa-map-marker-alt w-5 text-indigo-500"></i> {{ $settings['school_address'] }}</p>
                    @endif
                    @if(!empty($settings['school_phone']))
                        <p><i class="fas fa-phone w-5 text-indigo-500"></i> {{ $settings['school_phone'] }}</p>
                    @endif
                    @if(!empty($settings['school_email']))
                        <p><i class="fas fa-envelope w-5 text-indigo-500"></i> {{ $settings['school_email'] }}</p>
                    @endif
                </div>
            </div>

            {{-- Media Sosial --}}
            <div class="flex justify-center md:justify-end gap-6 text-2xl">
                @if(!empty($settings['social_facebook']))
                    <a href="{{ $settings['social_facebook'] }}" target="_blank" class="hover:text-indigo-500 transition-all transform hover:scale-110">
                        <i class="fab fa-facebook"></i>
                    </a>
                @endif

                @if(!empty($settings['social_instagram']))
                    <a href="{{ $settings['social_instagram'] }}" target="_blank" class="hover:text-pink-500 transition-all transform hover:scale-110">
                        <i class="fab fa-instagram"></i>
                    </a>
                @endif
                
                
            </div>
        </div>

        <div class="border-t border-slate-800 mt-12 pt-8 text-center text-slate-500 text-[10px] uppercase tracking-widest">
            © {{ date('Y') }} {{ $schoolName }} — Sistem Absensi QR Code
        </div>
    </div>
</footer>
</body>
</html>