From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/stage-1: fix mount replacement in extra-utils
Date: Wed, 19 Jul 2023 09:23:20 +0000
Message-ID: <244033.c1641739490@nixpkgs.nixlore.dev>
In-Reply-To: <244033@nixpkgs.nixlore.dev>
References: <244033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244033#issuecomment-1641739490
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why would you want to merge both?

If the symlink ever changes we would have the same problem again.
