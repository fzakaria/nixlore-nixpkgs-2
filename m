From: "snicket2100" <snicket2100@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rbfeeder: init at 1.0.8
Date: Mon, 11 Jul 2022 22:16:36 +0000
Message-ID: <180697.c1180922439@nixpkgs.nixlore.dev>
In-Reply-To: <180697@nixpkgs.nixlore.dev>
References: <180697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180697#issuecomment-1180922439
X-GitHub-Login: snicket2100
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> nit: When building the project, not all targets are useful. You could skip the benchmarks and build just the `rbfeeder`, since that's what's installed.

Ah, thanks. Making such change.
