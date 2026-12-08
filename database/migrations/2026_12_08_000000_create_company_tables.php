<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::create('articles', function (Blueprint $t) {
            $t->id(); $t->string('title'); $t->text('content'); $t->string('image');
        });
        Schema::create('galleries', function (Blueprint $t) {
            $t->id(); $t->string('title'); $t->string('image');
        });
        Schema::create('profiles', function (Blueprint $t) {
            $t->id(); $t->string('name'); $t->text('about'); $t->text('address'); $t->string('phone'); $t->string('email');
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('articles');
        Schema::dropIfExists('galleries');
        Schema::dropIfExists('profiles');
    }
};
