From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vulkan-sdk: 1.3.224.0 -> 1.3.224.1
Date: Tue, 06 Sep 2022 22:52:38 +0000
Message-ID: <189290.c1238729436@nixpkgs.nixlore.dev>
In-Reply-To: <189290@nixpkgs.nixlore.dev>
References: <189290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189290#issuecomment-1238729436
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @PedroHLC they likely meant `Vulkan` -> `vulkan`.

No, I did not. Each package should receive its own commit according to the contributing guide like noted one comment earlier. This would also trigger ofborg for every package.

> We could save user's bandwidth since https://github.com/NixOS/nixpkgs/pull/187918 is still in staging-next, and lots of packages just received a dummy version bump (new tag points to the same commit as older tag).

That wouldn't really be inline with the [staging-next policy in the contributing guide](https://github.com/NixOS/nixpkgs/blob/master/doc/contributing/submitting-changes.chapter.md#staging-next-branch-submitting-changes-staging-next-branch).
