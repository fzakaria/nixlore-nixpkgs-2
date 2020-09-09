From: "zookatron" <zookatron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] csvkit: fix build
Date: Wed, 09 Sep 2020 19:44:09 +0000
Message-ID: <97517.c689778330@nixpkgs.nixlore.dev>
In-Reply-To: <97517@nixpkgs.nixlore.dev>
References: <97517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97517#issuecomment-689778330
X-GitHub-Login: zookatron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for taking the time to update these packages more thoroughly @doronbehar. For my changes I was just trying to make the minimal changes necessary for [Zero Hydra Failures](https://github.com/NixOS/nixpkgs/issues/97479) and I did not update the package version itself as my understanding is that we should avoid updating the package versions themselves when back-porting changes to an already stable branch.
