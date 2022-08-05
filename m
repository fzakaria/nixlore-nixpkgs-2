From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] arrow-cpp: 8.0.0 -> 9.0.0
Date: Fri, 05 Aug 2022 19:57:51 +0000
Message-ID: <185124.c1206809434@nixpkgs.nixlore.dev>
In-Reply-To: <185124@nixpkgs.nixlore.dev>
References: <185124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185124#issuecomment-1206809434
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like setting `CMAKE_FIND_PACKAGE_PREFER_CONFIG=OFF` allows me to remove the patch I had to add.
