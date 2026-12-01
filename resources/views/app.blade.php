<!DOCTYPE html>
<html lang="{{ str_replace('_', '-', app()->getLocale()) }}">
    <head>
        <meta charset="utf-8">
        <meta name="viewport" content="width=device-width, initial-scale=1">
        <meta name="description" content="সমাজসেবা অধিদপ্তর — বিক্রয়, পণ্য ও মজুদ ব্যবস্থাপনা সিস্টেম।">
        <meta name="theme-color" content="#059669">
        <title>সমাজসেবা অধিদপ্তর</title>
        <link rel="icon" type="image/png" sizes="64x64" href="{{ asset('favicon.png') }}">
        <link rel="icon" href="{{ asset('favicon.ico') }}" sizes="any">
        <link rel="apple-touch-icon" href="{{ asset('apple-touch-icon.png') }}">
        @viteReactRefresh
        @vite(['resources/css/app.css', 'resources/js/app.jsx'])
    </head>
    <body class="bg-slate-50 font-sans text-slate-900 antialiased">
        <div id="root"></div>
    </body>
</html>
