From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix libnvidia-container when running x-server on intel
Date: Fri, 28 Jan 2022 18:47:24 +0000
Message-ID: <132655.c1024509329@nixpkgs.nixlore.dev>
In-Reply-To: <132655@nixpkgs.nixlore.dev>
References: <132655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132655#issuecomment-1024509329
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess you probably have a reason why adding both "intel" and "nvidia" to the videoDrivers is not an option. Do you mind sharing what would be the downside of that? Sadly I'm not really proficient in all different modes one can use an Nvidia card. I think we'll need some extra eyes to figure out a good solution for that. 😅
