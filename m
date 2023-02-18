From: "chuangzhu" <chuangzhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] tbb: Split into tbb_2020_3 and tbb_2021_8
Date: Sat, 18 Feb 2023 14:58:12 +0000
Message-ID: <215689.r1304595416@nixpkgs.nixlore.dev>
In-Reply-To: <215689@nixpkgs.nixlore.dev>
References: <215689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215689#pullrequestreview-1304595416
X-GitHub-Login: chuangzhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GCC 12 isn't supported in v2021.8.0 according to oneapi-src/oneTBB#823, and patches from oneapi-src/oneTBB#866 doesn't seem to be applicable :(
