From: "exarkun" <exarkun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nvidia: Fix AMD APU for Prime Sync
Date: Mon, 14 Mar 2022 00:00:59 +0000
Message-ID: <153091.c1066212146@nixpkgs.nixlore.dev>
In-Reply-To: <153091@nixpkgs.nixlore.dev>
References: <153091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153091#issuecomment-1066212146
X-GitHub-Login: exarkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a system with an amd 5900HS and nvidia GA104M currently running nixos 21.11 which I am happy to use to test any backport of this fix (indeed, I tested backport of my own making a while ago and it was a definite improvement over what I get from vanilla 21.11).
