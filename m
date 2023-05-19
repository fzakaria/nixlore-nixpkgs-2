From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.manim: 0.16.0.post0 -> 0.17.2
Date: Fri, 19 May 2023 08:42:50 +0000
Message-ID: <212484.c1554242672@nixpkgs.nixlore.dev>
In-Reply-To: <212484@nixpkgs.nixlore.dev>
References: <212484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212484#issuecomment-1554242672
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently fails with
```
       > ERROR: Could not find a version that satisfies the requirement networkx<3.0,>=2.5 (from manim) (from versions: none)
       > ERROR: No matching distribution found for networkx<3.0,>=2.5
```
