From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] keepassxc: 2.6.6 -> 2.7.1
Date: Sun, 15 May 2022 10:36:44 +0000
Message-ID: <166010.c1126905466@nixpkgs.nixlore.dev>
In-Reply-To: <166010@nixpkgs.nixlore.dev>
References: <166010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166010#issuecomment-1126905466
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am highly in favor of merging this.
The current status does not compile on darwin and with this PR it continues to work for `linux`.

Since I do not own a `darwin` device it is quite hard/impossible work to figure out why it does not.

So my idea is to merge this and someone with a darwin device proposes another PR to fix the compilation.

ping @jonafato @turion
