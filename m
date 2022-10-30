From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flashrom: Drop unneeded dependencies
Date: Sun, 30 Oct 2022 19:38:04 +0000
Message-ID: <198546.c1296335075@nixpkgs.nixlore.dev>
In-Reply-To: <198546@nixpkgs.nixlore.dev>
References: <198546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198546#issuecomment-1296335075
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The following issues got detected with the above build packages. Please fix at least the ones listed with your changed packages:
> flashrom:

Well, flashrom uses GPLv2 as well as GPLv2+. It depends on the file. So what should I do?

I guess it's nothing urgent and it shouldn't block this PR. So I would just create a separate PR for that.
