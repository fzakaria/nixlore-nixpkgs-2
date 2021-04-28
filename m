From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installing neovim with nix-env: Assertion failed: (size_ < capacity_), function push_back, file src/libexpr/attr-set.hh, line 54
Date: Wed, 28 Apr 2021 17:18:51 +0000
Message-ID: <121048.c828633025@nixpkgs.nixlore.dev>
In-Reply-To: <121048@nixpkgs.nixlore.dev>
References: <121048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121048#issuecomment-828633025
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Duplicate of #112465
Should be fixed by https://github.com/NixOS/nix/pull/4634
