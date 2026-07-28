<?php

use Illuminate\Support\Facades\Route;

Route::prefix('v1')->group(function (): void {
    Route::post('/auth/login', fn () => response()->json(['status' => 'not-bootstrapped']));
    Route::post('/auth/refresh', fn () => response()->json(['status' => 'not-bootstrapped']));
});

