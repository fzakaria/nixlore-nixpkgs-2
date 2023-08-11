From: "rardiol" <rardiol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_NixOS_doesn=E2=80=99t_boot:_symbol_grub=5Fis=5Fshim=5Flock?= =?utf-8?q?=5Fenabled_not_found?=
Date: Fri, 11 Aug 2023 01:16:55 +0000
Message-ID: <243026.c1674109909@nixpkgs.nixlore.dev>
In-Reply-To: <243026@nixpkgs.nixlore.dev>
References: <243026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243026#issuecomment-1674109909
X-GitHub-Login: rardiol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From what I gathered from the comments this has something to do with a version mismatch when re-installing grub? But why doesn't nixos-rebuild boot --install-bootloader fix the issue then?

Bug closed as invalid: https://savannah.gnu.org/bugs/index.php?64406
