<?php

use App\Http\Controllers\ProfileController;
use App\Http\Controllers\AdminController;
use App\Http\Controllers\AppsController;
use App\Http\Controllers\NotificationController;
use Illuminate\Foundation\Application;
use Illuminate\Support\Facades\Route;
use Inertia\Inertia;
use App\Http\Controllers\TrackingController;

Route::get('/', function () {
    return Inertia::render('Welcome', [
        'canLogin' => Route::has('login'),
        'canRegister' => Route::has('register'),
        'laravelVersion' => Application::VERSION,
        'phpVersion' => PHP_VERSION,
    ]);
});

Route::get('/application', [AppsController::class, 'index'])
    ->middleware(['auth', 'verified'])
    ->name('dashboard');

Route::middleware('auth')->group(function () {
    Route::get('/profile', [ProfileController::class, 'edit'])->name('profile.edit');
    Route::patch('/profile', [ProfileController::class, 'update'])->name('profile.update');
    Route::delete('/profile', [ProfileController::class, 'destroy'])->name('profile.destroy');
    Route::get('/tracking/manage', [TrackingController::class, 'index'])->name('tracking.manage');
    Route::post('/tracking/manage', [TrackingController::class, 'store'])->name('tracking.store');
    Route::put('/tracking/manage/{tracking}', [TrackingController::class, 'update'])->name('tracking.update');
    Route::delete('/tracking/manage/{tracking}', [TrackingController::class, 'destroy'])->name('tracking.destroy');
    Route::get('/tracking/track', [TrackingController::class, 'trackPage'])->name('tracking.track.page');
    Route::get('/tracking/track/search', [TrackingController::class, 'trackSearch'])->name('tracking.track.search');

    // Notification routes
    Route::prefix('notifications')->name('notifications.')->group(function () {
        Route::get('/', [NotificationController::class, 'index'])->name('index');
        Route::get('/unread-count', [NotificationController::class, 'getUnreadCount'])->name('unread-count');
        Route::get('/recent', [NotificationController::class, 'getRecent'])->name('recent');
        Route::get('/{notification}', [NotificationController::class, 'show'])->name('show');
        Route::patch('/{notification}/mark-as-read', [NotificationController::class, 'markAsRead'])->name('mark-as-read');
        Route::patch('/mark-all-as-read', [NotificationController::class, 'markAllAsRead'])->name('mark-all-as-read');
        Route::delete('/{notification}', [NotificationController::class, 'destroy'])->name('destroy');
    });

    // Branch switching endpoints
    Route::prefix('core')->group(function () {
        Route::get('/branches/my', [\App\Http\Controllers\Admin\CoreBranchUserController::class, 'myBranches'])->name('core.branches.my');
        Route::patch('/users/me/branch', [\App\Http\Controllers\Admin\CoreBranchUserController::class, 'updateMyBranch'])->name('core.users.me.branch');
    });
});

require __DIR__.'/auth.php';
