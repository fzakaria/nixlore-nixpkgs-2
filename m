From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross-compiling nixos for armv6l failing to build File-ShareDir
Date: Sun, 07 Feb 2021 20:56:28 +0000
Message-ID: <112173.c774760427@nixpkgs.nixlore.dev>
In-Reply-To: <112173@nixpkgs.nixlore.dev>
References: <112173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112173#issuecomment-774760427
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi!

a0d34c7 was reverted by 33fd4153ccaf390df83a0400b7fd71833d6ba903 (in #110908) it's currently in staging-next. I hope this fixes the issue.
