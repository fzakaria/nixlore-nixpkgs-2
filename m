From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/filesystems: enum type for supportedFilesystems
Date: Wed, 06 Sep 2023 07:40:28 +0000
Message-ID: <253003.c1707831289@nixpkgs.nixlore.dev>
In-Reply-To: <253003@nixpkgs.nixlore.dev>
References: <253003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253003#issuecomment-1707831289
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At least `ceph` and `overlayfs` are still missing. I still think we need some kind of escape so arbitrary filesystems not listed here can be used.
