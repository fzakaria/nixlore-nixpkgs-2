From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] file: move headers and mans to "dev" and "man" outputs
Date: Sun, 16 Apr 2023 13:25:53 +0000
Message-ID: <226405.r1386949922@nixpkgs.nixlore.dev>
In-Reply-To: <226405@nixpkgs.nixlore.dev>
References: <226405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226405#pullrequestreview-1386949922
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested several dependents, including `pistol` and `pkgsStatic.pistol`. Tested via an overlay, and haven't applied this change to all intermediate packages.

Reviewed-by: doronbehar <doronbehar@users.noreply.github.com>
