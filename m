From: "roedals" <roedals@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [20.03] libvirtd: polkit integration, security fixes (#87576)
Date: Sat, 08 Aug 2020 08:22:19 +0000
Message-ID: <94861.c670843939@nixpkgs.nixlore.dev>
In-Reply-To: <94861@nixpkgs.nixlore.dev>
References: <94861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94861#issuecomment-670843939
X-GitHub-Login: roedals
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the reason the PR was never made might be that Polkit is already enabled by default. But I just opened #94926, which just adds an assertion.
