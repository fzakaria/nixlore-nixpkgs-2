From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/switch-to-configuration: Few minor/medium improvements
Date: Fri, 11 Mar 2022 12:31:19 +0000
Message-ID: <163069.c1065071844@nixpkgs.nixlore.dev>
In-Reply-To: <163069@nixpkgs.nixlore.dev>
References: <163069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163069#issuecomment-1065071844
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also rebased in support for `RefuseManualStart` and `X-OnlyManualStart` when starting a non-reloadable unit, including a test case.

If nobody has objections, I'm inclined to merge this weekend.
@GrahamcOfBorg test switchTest
