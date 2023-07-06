From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] milkytracker: adopt, 1.03.00 -> 1.04.00
Date: Thu, 06 Jul 2023 18:40:00 +0000
Message-ID: <241669.c1624149541@nixpkgs.nixlore.dev>
In-Reply-To: <241669@nixpkgs.nixlore.dev>
References: <241669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241669#issuecomment-1624149541
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building on Darwin requires a real Xcode installation for `ibtool`, which I unfortunately don't have and can't get on my macOS system. Hoping that I can get it done via only Ofborg's build tests, otherwise we'll go back to Linux-only.
