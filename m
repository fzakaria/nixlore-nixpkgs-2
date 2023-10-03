From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] u-boot: 2023.07.02 -> 2023.10
Date: Tue, 03 Oct 2023 18:58:07 +0000
Message-ID: <258701.r1655913364@nixpkgs.nixlore.dev>
In-Reply-To: <258701@nixpkgs.nixlore.dev>
References: <258701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258701#pullrequestreview-1655913364
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

(No changes requested)

All devices should be tried to be built (pkgsCross on their arch) before merging.

It is fine to assume `built == valid`, given the track record of U-Boot.
