From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] hardening flags: add `FORTIFY_SOURCE=3` support
Date: Mon, 20 Feb 2023 22:36:32 +0000
Message-ID: <212498.c1437634436@nixpkgs.nixlore.dev>
In-Reply-To: <212498@nixpkgs.nixlore.dev>
References: <212498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212498#issuecomment-1437634436
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still don't understand how this PR is related, because it doesn't actually _enable_ `fortify3` by default, even on gcc 12.
