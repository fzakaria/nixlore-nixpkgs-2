From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pytibber: 0.24.0 -> 0.25.2
Date: Wed, 14 Sep 2022 15:07:37 +0000
Message-ID: <190552.c1246911159@nixpkgs.nixlore.dev>
In-Reply-To: <190552@nixpkgs.nixlore.dev>
References: <190552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190552#issuecomment-1246911159
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We don't run the tests anyway since they touch the network. Removed pytz.
