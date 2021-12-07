From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/switch-to-configuration: Restart systemd when system.conf is changed
Date: Tue, 07 Dec 2021 12:41:44 +0000
Message-ID: <149342.c987890141@nixpkgs.nixlore.dev>
In-Reply-To: <149342@nixpkgs.nixlore.dev>
References: <149342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149342#issuecomment-987890141
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@stigtsp is this relevant in this case? I thought the `//` should catch this issue. I'm not really keen on introducing another Perl dependency into switch-to-configuration.pl
