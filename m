From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] treewide: migrate buildDotnetModule update scripts to use fetch-deps
Date: Sun, 11 Sep 2022 19:39:57 +0000
Message-ID: <187359.c1243029330@nixpkgs.nixlore.dev>
In-Reply-To: <187359@nixpkgs.nixlore.dev>
References: <187359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187359#issuecomment-1243029330
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Generated lockfiles for a few packages on both `x86_64-linux` and `x86_64-darwin`, works fine.

Result of `nixpkgs-review pr 187359` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- ArchiSteamFarm
