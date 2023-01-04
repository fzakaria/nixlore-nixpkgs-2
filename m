From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python310Packages.starlette: 0.20.4 -> 0.21.0
Date: Wed, 04 Jan 2023 22:19:03 +0000
Message-ID: <193923.r1236552853@nixpkgs.nixlore.dev>
In-Reply-To: <193923@nixpkgs.nixlore.dev>
References: <193923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193923#pullrequestreview-1236552853
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Build and tests pass for starlette & fastapi packages on my laptop (x86_64-linux). LGTM :heavy_check_mark: 

Unfortunately my PC is not powerful enough to run a nixpkgs-review on this PR (500+ rebuilds).

I hope this will be merged soon, I need these package updates to upgrade the gns3Packages.serverPreview package :smile: 

I'm not sure, but maybe you should target staging? Looks like there is more than 500+ rebuilds.

Reviewed-by: anthonyroussel <anthonyroussel@users.noreply.github.com>
