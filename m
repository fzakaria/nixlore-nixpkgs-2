From: "danderson" <danderson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [Backport release-22.11] tailscale 1.32.3 -> 1.36.2
Date: Tue, 14 Mar 2023 19:06:57 +0000
Message-ID: <220127.c1468679463@nixpkgs.nixlore.dev>
In-Reply-To: <220127@nixpkgs.nixlore.dev>
References: <220127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220127#issuecomment-1468679463
X-GitHub-Login: danderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From the acceptable backporting criteria, I think the ones that apply to tailscale are new functionality or patch release, with no breaking changes. We don't require clients to be up to date the way e.g. discord does, newer clients just usually have more nice things.
