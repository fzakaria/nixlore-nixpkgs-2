From: "Keij0" <Keij0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tdesktop: 2.7.4 -> 2.7.5
Date: Thu, 03 Jun 2021 18:32:57 +0000
Message-ID: <125538.c854088676@nixpkgs.nixlore.dev>
In-Reply-To: <125538@nixpkgs.nixlore.dev>
References: <125538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125538#issuecomment-854088676
X-GitHub-Login: Keij0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What could cause it then? I just ran that review command inside of nixpkgs, I don't see a reason for it to fail that way and the tarball should be verified after download, right? I have early-oom and zram enabled on my system and firefox consumes an awful lot of RAM, it didn't look like it killed it and early-oom doesn't seem to log what it does, I'll close everything and try to build again, brb
