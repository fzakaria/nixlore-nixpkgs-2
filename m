From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/opensnitch: Add options to configure daemon
Date: Mon, 28 Feb 2022 08:15:42 +0000
Message-ID: <161492.c1053998213@nixpkgs.nixlore.dev>
In-Reply-To: <161492@nixpkgs.nixlore.dev>
References: <161492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161492#issuecomment-1053998213
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you @aanderse it is working now :) Only thing I noticed is that the `opensnitch.settings` interface also accepts arbitrary options and appends them to `default-config.json`. If that's okay and intended I guess everything should be okay now :)
