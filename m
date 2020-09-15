From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: twemoji-color-font: Use release tarball font instead of building from source to reduce build times?
Date: Tue, 15 Sep 2020 06:06:10 +0000
Message-ID: <97871.c692486849@nixpkgs.nixlore.dev>
In-Reply-To: <97871@nixpkgs.nixlore.dev>
References: <97871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97871#issuecomment-692486849
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In current settings the job often times out on Hydra (and needs to be restarted manually).

I'm sorry, I confused the two packages.  It's apparently the other one that's timing out on Hydra: https://hydra.nixos.org/job/nixos/release-20.03/nixpkgs.twitter-color-emoji.x86_64-linux
