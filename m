From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: noto-fonts-cjk: does not display correctly since #166600
Date: Sat, 07 May 2022 22:50:03 +0000
Message-ID: <171976.c1120312077@nixpkgs.nixlore.dev>
In-Reply-To: <171976@nixpkgs.nixlore.dev>
References: <171976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171976#issuecomment-1120312077
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Arch has some patches which allow using a system Electron 16 with Discord: https://aur.archlinux.org/packages/discord_arch_electron. But I think the font issue needs at least Electron 17, which according to a comment doesn't work for this patched Discord due to some JS issue.
