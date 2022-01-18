From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-desktop-portal-wlr: 0.4.0 -> 0.5.0
Date: Tue, 18 Jan 2022 09:43:57 +0000
Message-ID: <148883.c1015236646@nixpkgs.nixlore.dev>
In-Reply-To: <148883@nixpkgs.nixlore.dev>
References: <148883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148883#issuecomment-1015236646
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Any update on this?

We need people who are familiar with this package to read the upstream change and [test the package (and affected modules)](https://nixos.wiki/wiki/Nixpkgs/Reviewing_changes) before merging, if you think this update looks good please leave a comment :-)

@ofborg build xdg-desktop-portal-wlr
@ofborg test sway
