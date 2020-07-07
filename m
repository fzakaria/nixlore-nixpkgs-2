From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grub: Fix incorrect upgrade to new `jsonStateLine`
Date: Tue, 07 Jul 2020 21:58:53 +0000
Message-ID: <92520.c655157990@nixpkgs.nixlore.dev>
In-Reply-To: <92520@nixpkgs.nixlore.dev>
References: <92520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92520#issuecomment-655157990
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed that grub-install is not run once, but on every deploy now. Could this be related to this change?
