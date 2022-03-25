From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networkd - applying links requires restart systemd-udev-trigger.service
Date: Fri, 25 Mar 2022 01:24:36 +0000
Message-ID: <165714.c1078563704@nixpkgs.nixlore.dev>
In-Reply-To: <165714@nixpkgs.nixlore.dev>
References: <165714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/165714#issuecomment-1078563704
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm wondering if this is causing udev to bail and not apply all my rules: #165719
