From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plasma does not pass color theme to gtk 4 apps
Date: Mon, 17 Jan 2022 17:32:54 +0000
Message-ID: <155293.c1014765866@nixpkgs.nixlore.dev>
In-Reply-To: <155293@nixpkgs.nixlore.dev>
References: <155293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155293#issuecomment-1014765866
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That looks like Breeze colours to me. Perhaps you need to use `Breeze-Dark`, looking at the contents of `libsForQt5.breeze-gtk` package.
