From: "Net-Mist" <Net-Mist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hebrew spell checker by default
Date: Mon, 03 Jan 2022 22:03:54 +0000
Message-ID: <152981.c1004388494@nixpkgs.nixlore.dev>
In-Reply-To: <152981@nixpkgs.nixlore.dev>
References: <152981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152981#issuecomment-1004388494
X-GitHub-Login: Net-Mist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure to understand why hspell in an exception compared to all the other language-specific spell checkers.
As far as I know, users who want Hebrew spell checking could install `aspellDicts.he`, which would provide the same feature ?

I'm very new to Nix, so I'm not sure how we can enable it without having to rebuild enchant. Do you have any suggestion ?
