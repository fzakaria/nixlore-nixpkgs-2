From: "ylh" <ylh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] moltenvk: refactor, update, and fix breakage
Date: Thu, 21 Jul 2022 05:02:56 +0000
Message-ID: <180988.c1191041579@nixpkgs.nixlore.dev>
In-Reply-To: <180988@nixpkgs.nixlore.dev>
References: <180988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180988#issuecomment-1191041579
X-GitHub-Login: ylh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

data point: under 3adeb79, `vkquake` successfully builds and plays on `aarch64-darwin`:

![vkq](https://user-images.githubusercontent.com/9125590/180133149-7b627177-cd8e-4c20-8853-2c9bf7063e0b.png)

and not a whiff of `/Applications/Xcode.app` in sight! this PR gets my vote of confidence ❤️
