From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cmake/setup-hook.sh: Don't skip build-RPATH
Date: Sat, 16 Jul 2022 07:17:08 +0000
Message-ID: <108496.c1186106249@nixpkgs.nixlore.dev>
In-Reply-To: <108496@nixpkgs.nixlore.dev>
References: <108496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108496#issuecomment-1186106249
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A few more RPATH-related failures from `staging-next`:

- [x] tenacity: https://hydra.nixos.org/build/183731168
- [x] mudlet: https://hydra.nixos.org/build/183869387
- [x] linphone: https://hydra.nixos.org/build/183744709
- [x] in-formant: https://hydra.nixos.org/build/183626680
- [x] ccextractor: https://hydra.nixos.org/build/183754104
- [x] audacity: https://hydra.nixos.org/build/183740213
