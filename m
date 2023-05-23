From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dolphin: add qtimageformats
Date: Tue, 23 May 2023 10:55:12 +0000
Message-ID: <233248.r1439370362@nixpkgs.nixlore.dev>
In-Reply-To: <233248@nixpkgs.nixlore.dev>
References: <233248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233248#pullrequestreview-1439370362
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested this on RAW images, and they now have thumbnails in dolphin.

Result of `nixpkgs-review pr 233248` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built:

- libsForQt5.dolphin (plasma5Packages.dolphin)
- libsForQt5.dolphin-plugins (plasma5Packages.dolphin-plugins)
- libsForQt5.dolphin-plugins.dev (plasma5Packages.dolphin-plugins.dev)
- libsForQt5.dolphin.dev (plasma5Packages.dolphin.dev)

Reviewed-by: jopejoe1 <jopejoe1@users.noreply.github.com>
