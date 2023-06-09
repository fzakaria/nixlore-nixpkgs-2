From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.monai: 1.1.0 -> 1.2.0
Date: Fri, 09 Jun 2023 14:21:28 +0000
Message-ID: <236725.c1584661668@nixpkgs.nixlore.dev>
In-Reply-To: <236725@nixpkgs.nixlore.dev>
References: <236725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236725#issuecomment-1584661668
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems to be a hash mismatch. I got `sha256-nMxROOBkLPmw1GRKiZq6WGJq93LOpSg/7zIVOg+WzC8=` on `x86_64-linux`.

@natsukium fixed -- this happened to me also while I was making the PR so it's possible they bumped the tag right after making the release.
