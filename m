From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudatext: init at 1.111.0
Date: Sat, 05 Sep 2020 16:23:07 +0000
Message-ID: <97063.c687631957@nixpkgs.nixlore.dev>
In-Reply-To: <97063@nixpkgs.nixlore.dev>
References: <97063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97063#issuecomment-687631957
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**TODO** for future:
- [ ] build on darwin (requires [fpc](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/compilers/fpc/default.nix)/[lazarus](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/compilers/fpc/lazarus.nix) support on darwin)
- [x] optional [build with qt5](https://wiki.freepascal.org/CudaText#Linux_Qt5_build) widgetset (requires [libqt5pas](https://wiki.freepascal.org/Qt5_Interface#libqt5pas) missed in nixpkgs)
