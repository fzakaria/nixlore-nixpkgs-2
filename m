From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: QT6 programs fail when using a custom keyboard layout
Date: Mon, 24 Apr 2023 10:16:19 +0000
Message-ID: <226484.c1519849509@nixpkgs.nixlore.dev>
In-Reply-To: <226484@nixpkgs.nixlore.dev>
References: <226484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226484#issuecomment-1519849509
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should be fixed on nixpkgs-unstable now!

I'm happy to backport it to 22.11 as well if anyone wants to advocate for that (I'd just do it without asking, but I feel like I'd end up compiling qt6 to verify the backport works, which is a lot of cpu cycles to burn).
