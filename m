From: "s1341" <s1341@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] WIP: android: Fix prebuilt toolchain
Date: Mon, 22 Mar 2021 06:54:43 +0000
Message-ID: <113122.c803811574@nixpkgs.nixlore.dev>
In-Reply-To: <113122@nixpkgs.nixlore.dev>
References: <113122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113122#issuecomment-803811574
X-GitHub-Login: s1341
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the list of packages to check after any changes:
1. protobuf - tests C++
2. attr - test libtool
3. wayland - tests rpath
