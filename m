From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.11] memtest86-efi: 8.4 -> 9.3.1000
Date: Fri, 18 Feb 2022 00:57:17 +0000
Message-ID: <160490.c1043689834@nixpkgs.nixlore.dev>
In-Reply-To: <160490@nixpkgs.nixlore.dev>
References: <160490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160490#issuecomment-1043689834
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My thought is you can't break anyone's setup because this is already broken man_shrugging

Well, if they already have it, they already have it. `memtest86-efi` still builds on my systems, because my CI put the `src` into our binary cache. That doesn't mean I'm not in favor of this, it just means your assertion isn't true for me personally.
