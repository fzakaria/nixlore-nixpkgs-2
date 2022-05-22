From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] archisteamfarm: 5.2.2.4 -> 5.2.5.7
Date: Sun, 22 May 2022 14:31:53 +0000
Message-ID: <173903.r980975940@nixpkgs.nixlore.dev>
In-Reply-To: <173903@nixpkgs.nixlore.dev>
References: <173903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173903#pullrequestreview-980975940
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, I was able to cross compile for aarch64 (with #173889 added on top of this PR) just fine as well :+1:

Result of `nixpkgs-review pr 173903` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  1 package built:

- ArchiSteamFarm

Reviewed-by: IvarWithoutBones <IvarWithoutBones@users.noreply.github.com>
