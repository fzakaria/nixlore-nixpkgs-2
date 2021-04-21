From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] freeimage: Unbundle dependencies, fix aarch64 support, and other fixes
Date: Wed, 21 Apr 2021 23:47:19 +0000
Message-ID: <92708.c824435951@nixpkgs.nixlore.dev>
In-Reply-To: <92708@nixpkgs.nixlore.dev>
References: <92708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92708#issuecomment-824435951
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This might have broken freeimage on macOS: https://hydra.nixos.org/job/nixpkgs/trunk/freeimage.x86_64-darwin/all
Trying to build https://github.com/NixOS/nixpkgs/commit/be94ded77feb048e181d3cda4abddee66fd3d63d locally now.
