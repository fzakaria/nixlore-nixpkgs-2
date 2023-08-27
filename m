From: "hexop" <hexop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [23.05] dendrite: 0.12.0 -> 0.13.3
Date: Sun, 27 Aug 2023 04:51:08 +0000
Message-ID: <251451.c1694569419@nixpkgs.nixlore.dev>
In-Reply-To: <251451@nixpkgs.nixlore.dev>
References: <251451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251451#issuecomment-1694569419
X-GitHub-Login: hexop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for notifying me of my rookie mistakes @ajs124, I have now properly backported all the necessary commits, this time making sure that I used the proper flags for the cherry-pick. I think I am using the correct branches (release-23.05) as it's stated in CONTRIBUTING.md, did I mess up in any way?
