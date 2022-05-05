From: "jyooru" <jyooru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg.xorgserver: apply patch fixing crashes
Date: Thu, 05 May 2022 02:11:25 +0000
Message-ID: <171113.c1118099227@nixpkgs.nixlore.dev>
In-Reply-To: <171113@nixpkgs.nixlore.dev>
References: <171113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171113#issuecomment-1118099227
X-GitHub-Login: jyooru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested this by merging this PR into nixos-unstable-small locally, and using that as my nixpkgs input. I'm going to rebuild my system using this branch as the nixpkgs input and see if that changes anything.

I also have an AMD GPU, so I don't think it's that.
