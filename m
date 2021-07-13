From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Riscv gcc refuses to evaluate for riscv64-embedded
Date: Tue, 13 Jul 2021 22:28:11 +0000
Message-ID: <120240.c879447639@nixpkgs.nixlore.dev>
In-Reply-To: <120240@nixpkgs.nixlore.dev>
References: <120240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/120240#issuecomment-879447639
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pkgsCross.riscv64-embedded.stdenv.cc` works for me, what's the difference to  `pkgsCross.riscv64-embedded.gcc`? (Sorry if it's a noob question)
