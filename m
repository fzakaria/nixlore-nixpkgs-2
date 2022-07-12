From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cmake/setup-hook.sh: Don't skip build-RPATH
Date: Tue, 12 Jul 2022 06:41:30 +0000
Message-ID: <108496.c1181377011@nixpkgs.nixlore.dev>
In-Reply-To: <108496@nixpkgs.nixlore.dev>
References: <108496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108496#issuecomment-1181377011
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A few more RPATH-related failures:
- [x] btor2tools: https://hydra.nixos.org/build/183515853
- [x] codec2: https://hydra.nixos.org/build/183567456
- [x] ctpp2: https://hydra.nixos.org/build/183527915
- [x] seexpr: https://hydra.nixos.org/build/183564961
- [x] waifu2x-converter-cpp (maybe?): https://hydra.nixos.org/build/183518934
- [x] xc3sprog: https://hydra.nixos.org/build/183532528
- [x] zig: https://hydra.nixos.org/build/183576840
