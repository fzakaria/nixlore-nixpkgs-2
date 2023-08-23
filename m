From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libavif: disable thumbnailer if !build.canExecute host
Date: Wed, 23 Aug 2023 05:15:24 +0000
Message-ID: <250900.c1689293821@nixpkgs.nixlore.dev>
In-Reply-To: <250900@nixpkgs.nixlore.dev>
References: <250900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250900#issuecomment-1689293821
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, I already submitted nearly the same PR

Sorry I just noticed that.  There is no backlink to it in #250610.  Also I already had this commit in my local tree.

> except I didn't use `canExecute` and avoid a mass-rebuild by keeping the blank line: #250813

Clever!
