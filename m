From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptsetup: drop manual -lgcc_s flag
Date: Tue, 26 Sep 2023 11:02:28 +0000
Message-ID: <257420.c1735310652@nixpkgs.nixlore.dev>
In-Reply-To: <257420@nixpkgs.nixlore.dev>
References: <257420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257420#issuecomment-1735310652
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build pkgsCross.musl64.cryptsetup pkgsMusl.cryptsetup pkgsStatic.cryptsetup pkgsMusl.pkgsCross.gnu64.cryptsetup
