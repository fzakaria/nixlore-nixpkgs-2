From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wipeout-rewrite: init at unstable-2023-08-13
Date: Sat, 09 Sep 2023 15:59:52 +0000
Message-ID: <248915.c1712543243@nixpkgs.nixlore.dev>
In-Reply-To: <248915@nixpkgs.nixlore.dev>
References: <248915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248915#issuecomment-1712543243
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream added an option to use SDL functions for finding the assets, which obsoletes the custom wrapper here: https://github.com/phoboslab/wipeout-rewrite/commit/108cfac9dc91566085ca048f6d001130b071f85f. I've just been busy with other projects & don't know what else has been changed since the commit packaged here. When I have time, I'll submit a bump after checking & testing.
