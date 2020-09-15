From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.exfat-nofuse: 2019-09-06 -> 2020-04-15
Date: Tue, 15 Sep 2020 11:06:10 +0000
Message-ID: <97577.c692644671@nixpkgs.nixlore.dev>
In-Reply-To: <97577@nixpkgs.nixlore.dev>
References: <97577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97577#issuecomment-692644671
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Builds fine for me on linux-x86_64, but can you comment/add commit message why you're changing the repo owner?

Main reason was because the upstream package didn't follow up on the open PRs (and the package therefore was broken). AUR did the same in https://aur.archlinux.org/packages/exfat-nofuse-dkms-git/
