From: "bew" <bew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rofi: 1.6.1 -> 1.7.0
Date: Thu, 02 Sep 2021 20:57:30 +0000
Message-ID: <136505.c912050706@nixpkgs.nixlore.dev>
In-Reply-To: <136505@nixpkgs.nixlore.dev>
References: <136505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136505#issuecomment-912050706
X-GitHub-Login: bew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Very rarely people update the release notes, it's almost always being done for major changes, luckily this rofi update isn't one, so you can skip that.

In this case, rofi dev didn't really prepared the deprecation / warned users it will be removed AFAIU, so it may look like a breaking change for people still using old themes, not rewritten to the new config language.
So I think it's important to mention it in the release.
