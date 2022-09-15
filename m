From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildRustPackage: allow not passing a FOD hash
Date: Thu, 15 Sep 2022 00:26:27 +0000
Message-ID: <190925.c1247430695@nixpkgs.nixlore.dev>
In-Reply-To: <190925@nixpkgs.nixlore.dev>
References: <190925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190925#issuecomment-1247430695
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If you want to split this PR the two hash commits should be fine for master but the NIX_BUILD_TOP commit needs to go to staging.

Done, moved over the `NIX_BUILD_TOP` commit to #191251 👍
