From: "alerque" <alerque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_sile:_0.13.3_=E2=86=92_0.14.1?=
Date: Sat, 06 Aug 2022 08:30:04 +0000
Message-ID: <185330.c1207174453@nixpkgs.nixlore.dev>
In-Reply-To: <185330@nixpkgs.nixlore.dev>
References: <185330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185330#issuecomment-1207174453
X-GitHub-Login: alerque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed in master upstream. Since the error is just a deprecation message being spit out a bit too aggressively but nothing broken I'm going to hold off on a patch release for a day or so. As this rolls out to production projects if anything serious comes up I'll address those and then send out a patch.
