From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/acme: add an option for reloading systemd services after renewal
Date: Tue, 15 Feb 2022 13:43:51 +0000
Message-ID: <140743.c1040291027@nixpkgs.nixlore.dev>
In-Reply-To: <140743@nixpkgs.nixlore.dev>
References: <140743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140743#issuecomment-1040291027
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Related issue where this PR might help:

> acme postfix reload logic can hang indefinitely, preventing mail server from starting

https://gitlab.com/simple-nixos-mailserver/nixos-mailserver/-/issues/232
