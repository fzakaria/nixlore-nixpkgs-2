From: "leifhelm" <leifhelm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsCross.riscv64.linux_6_2
Date: Wed, 12 Apr 2023 18:06:35 +0000
Message-ID: <225756.c1505712690@nixpkgs.nixlore.dev>
In-Reply-To: <225756@nixpkgs.nixlore.dev>
References: <225756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225756#issuecomment-1505712690
X-GitHub-Login: leifhelm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sry forgot to add the console output. There is a cycle with `dev` and `out`.
