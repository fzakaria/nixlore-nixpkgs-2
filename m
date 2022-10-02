From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yutto: 2.0.0b13 -> 2.0.0b15
Date: Sun, 02 Oct 2022 16:41:17 +0000
Message-ID: <194057.c1264684404@nixpkgs.nixlore.dev>
In-Reply-To: <194057@nixpkgs.nixlore.dev>
References: <194057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194057#issuecomment-1264684404
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @mweinelt Could you please tell me why yutto is not picked in #191333? I'm not familiar with the workflow.

Because we only work on python libraries in `pkgs/development/python-modules`.

>  How can I make sure I get the notificate so that I can update the package in time? Thanks!

Tough. We do bulk updates roughly every two months. I'm annnouncing those in our NixOS Python matrix room.
