From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-23.05] linuxPackages.apfs: 0.3.1 -> 0.3.3
Date: Sat, 15 Jul 2023 12:05:41 +0000
Message-ID: <243637.c1636748150@nixpkgs.nixlore.dev>
In-Reply-To: <243637@nixpkgs.nixlore.dev>
References: <243637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243637#issuecomment-1636748150
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is needed to allow the APFS kernel module to build for Linux 6.3. There should be no breaking changes.
