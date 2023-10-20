From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] blender: implement multiple versions, move to fetchFromGitea
Date: Fri, 20 Oct 2023 13:59:58 +0000
Message-ID: <257780.c1772794013@nixpkgs.nixlore.dev>
In-Reply-To: <257780@nixpkgs.nixlore.dev>
References: <257780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257780#issuecomment-1772794013
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 257780` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  4 packages failed to build:

- blender (blender-lts ,blenderVersions.blender_3_6 ,blenderVersions.lts ,blenderVersions.stable)
- blender-hip (blender-hip-lts ,blenderVersions.blender-hip_3_6)
- blenderVersions.blender-hip_3_3
- blenderVersions.blender_3_3
