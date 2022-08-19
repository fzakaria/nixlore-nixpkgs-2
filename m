From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xsimd: 7.5.0 -> 8.1.0
Date: Fri, 19 Aug 2022 20:39:45 +0000
Message-ID: <187380.c1221075982@nixpkgs.nixlore.dev>
In-Reply-To: <187380@nixpkgs.nixlore.dev>
References: <187380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187380#issuecomment-1221075982
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed that the arrow package doesn't use this xsimd any more, so no need to wait for that build.

`nixpkgs-review` successfully built python310Packages.xtensor-python python39Packages.xtensor-python xsimd xtensor.
