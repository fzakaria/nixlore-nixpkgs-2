From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] grpc: override abseil to use same std=c++14 version
Date: Fri, 08 Apr 2022 23:31:23 +0000
Message-ID: <167129.c1093476491@nixpkgs.nixlore.dev>
In-Reply-To: <167129@nixpkgs.nixlore.dev>
References: <167129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167129#issuecomment-1093476491
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could NOT find ZLIB (missing: ZLIB_LIBRARY) (found version "1.2.12")

Possibly another zlib cross issue? cc @Mindavi
