From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.pipInstallHook: avoid producing wrong direct_url.json file
Date: Wed, 17 May 2023 08:52:07 +0000
Message-ID: <229472.c1551006090@nixpkgs.nixlore.dev>
In-Reply-To: <229472@nixpkgs.nixlore.dev>
References: <229472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229472#issuecomment-1551006090
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If noone gets to understand the regressions within a couple days, I'll simply revert this (for now).  We were in stabilization phase for 23.05 release and no "breaking changes" were allowed.

/cc PR #232237
