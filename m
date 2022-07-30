From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: build of pkgsCross.aarch64-multiplatform.openalSoft with pipewire fails
Date: Sat, 30 Jul 2022 12:09:24 +0000
Message-ID: <183774.c1200146409@nixpkgs.nixlore.dev>
In-Reply-To: <183774@nixpkgs.nixlore.dev>
References: <183774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/183774#issuecomment-1200146409
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These unexpected headers are injected from `OSS` headers: `openal-soft-aarch64-unknown-linux-gnu> -- Found OSS: /nix/store/xy6ngc2gxqcypczxbahrqz31xr97m6gg-glibc-2.35-163-dev/include`.
