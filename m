From: "MartinLoeper" <MartinLoeper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openvpn3 won't work with glib:2-2.76 or superior
Date: Sun, 03 Sep 2023 12:08:01 +0000
Message-ID: <235986.c1704288287@nixpkgs.nixlore.dev>
In-Reply-To: <235986@nixpkgs.nixlore.dev>
References: <235986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/235986#issuecomment-1704288287
X-GitHub-Login: MartinLoeper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am monitoring the upstream issue since last week. I would like to work on a fix for this on NixOS as soon as the fixes for other distros are released as announced in the linked upstream issue.

This issue is really annoying as we rely on enterprise vpn with sso at Nesto which is not supported by openvpn2.
