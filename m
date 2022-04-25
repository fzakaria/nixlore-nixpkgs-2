From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: librsvg is nondeterministic: library and dynamic symbol order is unstable from build to build
Date: Mon, 25 Apr 2022 06:33:56 +0000
Message-ID: <142680.c1108131790@nixpkgs.nixlore.dev>
In-Reply-To: <142680@nixpkgs.nixlore.dev>
References: <142680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142680#issuecomment-1108131790
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did `nix build -f. librsvg --rebuild` a few times. Got no errors. Might be fixed. Or my environment changed subtly. Let's declare it closed.
