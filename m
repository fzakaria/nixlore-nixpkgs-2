From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Zig Issue Tracking
Date: Thu, 10 Aug 2023 14:18:19 +0000
Message-ID: <248016.c1673313597@nixpkgs.nixlore.dev>
In-Reply-To: <248016@nixpkgs.nixlore.dev>
References: <248016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248016#issuecomment-1673313597
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now the most important issue is cross-compilation, especially how to set variables and commandline flags to guarrantee the correct flags are being set.

This is a bit problematic because, basically, there is no "API" to help this.
