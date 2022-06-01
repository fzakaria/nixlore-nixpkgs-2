From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kernel-modules: inconsistent kernel versions: 5.15.z for 5.18.z
Date: Wed, 01 Jun 2022 22:58:47 +0000
Message-ID: <175776.c1144224485@nixpkgs.nixlore.dev>
In-Reply-To: <175776@nixpkgs.nixlore.dev>
References: <175776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175776#issuecomment-1144224485
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/175837 fixes unconditional part. Kernel selection would probably need to be addrssed as well.

/cc @legendofmiracles @MatthiasBenaets
