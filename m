From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs.pkgs.jinx: build .so file
Date: Fri, 07 Apr 2023 15:11:04 +0000
Message-ID: <224238.c1500376112@nixpkgs.nixlore.dev>
In-Reply-To: <224238@nixpkgs.nixlore.dev>
References: <224238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224238#issuecomment-1500376112
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have no idea where you get this, not from this PR apparently.

This comes from the package itself: if it doesn't detect the .so file, it compiles it.

@yuuyins: can you please open an issue and give details about the version of nixpkgs you are using as well as how you installed Emacs and jinx? This will help us help you.
