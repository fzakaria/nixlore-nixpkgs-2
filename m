From: "a-kenji" <a-kenji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onagre: fix add dependencies and wrap binary
Date: Wed, 31 May 2023 17:11:08 +0000
Message-ID: <235072.c1570606781@nixpkgs.nixlore.dev>
In-Reply-To: <235072@nixpkgs.nixlore.dev>
References: <235072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235072#issuecomment-1570606781
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jfvillablanca,
Thanks for checking!
Yes it runs successfully now for me, with the exception that it doesn't find desktop icons yet.

I tested in in sway.

Edit:

This works for me in:
- sway
- i3
- hyprland
- gnome (wayland)
