From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] optifinePackages: update versions, refactor version generation
Date: Wed, 21 Sep 2022 16:03:58 +0000
Message-ID: <192041.r1115719083@nixpkgs.nixlore.dev>
In-Reply-To: <192041@nixpkgs.nixlore.dev>
References: <192041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192041#pullrequestreview-1115719083
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thank you for all the work, this is looking great! I tested the script locally and it generated the lockfile as expected, and all the packages seem to work perfectly. This looks good to me :+1:

Result of `nixpkgs-review pr 192041` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  24 packages built:

- optifine (optifinePackages.optifine-latest ,optifinePackages.optifine_1_19_2)
- optifinePackages.optifine_1_10_2
- optifinePackages.optifine_1_11
- optifinePackages.optifine_1_12
- optifinePackages.optifine_1_12_1
- optifinePackages.optifine_1_13
- optifinePackages.optifine_1_13_1
- optifinePackages.optifine_1_14_2
- optifinePackages.optifine_1_14_3
- optifinePackages.optifine_1_15_2
- optifinePackages.optifine_1_16_1
- optifinePackages.optifine_1_16_2
- optifinePackages.optifine_1_16_3
- optifinePackages.optifine_1_16_4
- optifinePackages.optifine_1_18
- optifinePackages.optifine_1_18_1
- optifinePackages.optifine_1_18_2
- optifinePackages.optifine_1_19
- optifinePackages.optifine_1_19_1
- optifinePackages.optifine_1_7_2
- optifinePackages.optifine_1_8_0
- optifinePackages.optifine_1_8_8
- optifinePackages.optifine_1_9_0
- optifinePackages.optifine_1_9_2

Reviewed-by: IvarWithoutBones <IvarWithoutBones@users.noreply.github.com>
