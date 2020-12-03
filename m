From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] [backport: 20.09] darwin (Big Sur): tbd based stdenv
Date: Thu, 03 Dec 2020 17:38:54 +0000
Message-ID: <105799.c738168915@nixpkgs.nixlore.dev>
In-Reply-To: <105799@nixpkgs.nixlore.dev>
References: <105799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105799#issuecomment-738168915
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would definitively like to backport the fixes, we can test for regressions with a wip jobset to make sure nothing important was missed.  However I think it would be best to wait until bootstrapping and some of the missing stubs are sorted out.
