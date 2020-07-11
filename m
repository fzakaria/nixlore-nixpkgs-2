From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liburing: fix cross compilation
Date: Sat, 11 Jul 2020 11:40:38 +0000
Message-ID: <92887.c657050959@nixpkgs.nixlore.dev>
In-Reply-To: <92887@nixpkgs.nixlore.dev>
References: <92887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92887#issuecomment-657050959
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am already able to build `pkgsCross.armv7l-hf-multiplatform.liburing` and `pkgsCross.aarch64-multiplatform.liburing` on master - possibly due to https://github.com/NixOS/nixpkgs/commit/57a53677b457e11c91c7ade1edab40fb82fc934d already on master.
