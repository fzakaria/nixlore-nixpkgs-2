From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abootimg: fix cross compilation and set strictDeps
Date: Sun, 09 Jan 2022 10:19:21 +0000
Message-ID: <154083.c1008269460@nixpkgs.nixlore.dev>
In-Reply-To: <154083@nixpkgs.nixlore.dev>
References: <154083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154083#issuecomment-1008269460
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm this also fixes the build of `pkgsCross.aarch64-multiplatform.abootimg` (from `x86_64-linux`). Thanks!
