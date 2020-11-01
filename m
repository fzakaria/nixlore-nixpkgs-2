From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.xpadneo: 0.8.3 -> 0.8.4
Date: Sun, 01 Nov 2020 22:55:37 +0000
Message-ID: <102381.c720164806@nixpkgs.nixlore.dev>
In-Reply-To: <102381@nixpkgs.nixlore.dev>
References: <102381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102381#issuecomment-720164806
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 I noticed that the build was cached from a previous run, so I changed the `pname` to force a rebuild and I still don't have any problems building all 17 packages.
