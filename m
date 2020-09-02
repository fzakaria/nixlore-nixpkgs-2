From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/systemPackages: clean up
Date: Wed, 02 Sep 2020 16:47:45 +0000
Message-ID: <91213.c685861773@nixpkgs.nixlore.dev>
In-Reply-To: <91213@nixpkgs.nixlore.dev>
References: <91213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91213#issuecomment-685861773
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So due to the big variety of broken things (the `nixops` issue @dhess described is especially bad IMHO) and the fact that people "hope" that some things will change in the future I'm actually reconsidering my :+1: on this.

To avoid even more issues in the upcoming weeks I'd suggest to revert this patch, at least for 20.09.
