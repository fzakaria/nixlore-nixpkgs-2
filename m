From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protobuf: build with c++14
Date: Mon, 18 Sep 2023 22:15:45 +0000
Message-ID: <255844.c1724533763@nixpkgs.nixlore.dev>
In-Reply-To: <255844@nixpkgs.nixlore.dev>
References: <255844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255844#issuecomment-1724533763
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have checked the clang release notes again and found out that all versions from 6 to 15 default to C++14. Sorry for misleading you.

I just opened #255979 to allow a somewhat simpler approach to this kind of problem.
