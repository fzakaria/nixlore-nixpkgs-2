From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: whipper: FileNotFoundError when using `whipper cd rip`
Date: Wed, 02 Aug 2023 03:13:26 +0000
Message-ID: <246675.c1661424557@nixpkgs.nixlore.dev>
In-Reply-To: <246675@nixpkgs.nixlore.dev>
References: <246675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/246675#issuecomment-1661424557
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks; please try https://github.com/emilazy/nixpkgs/tree/cdrdao-fixes (patch: https://github.com/emilazy/nixpkgs/compare/9e1960bc196baf6881340d53dccb203a951745a2...cdrdao-fixes.diff).

Sadly it seems like neither cdrdao nor whipper get very much upstream maintainer attention these days...
