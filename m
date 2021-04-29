From: "lunik1" <lunik1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/adguardhome: init
Date: Thu, 29 Apr 2021 15:35:03 +0000
Message-ID: <120568.c829341866@nixpkgs.nixlore.dev>
In-Reply-To: <120568@nixpkgs.nixlore.dev>
References: <120568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120568#issuecomment-829341866
X-GitHub-Login: lunik1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pushed a commit that uses `DynamicUser`, remove options with no clear use case, and adds an `openFirewall` option for the webui.

Probably should all be squashed on merge.
