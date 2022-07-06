From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: irssi 1.4.1 fails to build on darwin arm64
Date: Wed, 06 Jul 2022 09:06:46 +0000
Message-ID: <180308.c1175975222@nixpkgs.nixlore.dev>
In-Reply-To: <180308@nixpkgs.nixlore.dev>
References: <180308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/180308#issuecomment-1175975222
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With https://github.com/NixOS/nixpkgs/pull/177772 the package was migrated to use `mason`. I don't have a `darwin` host at hand,. Thus I would only have the option to disable the builds for `aarch64-darwin` if no @NixOS/darwin-maintainers helps out.
