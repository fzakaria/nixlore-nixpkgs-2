From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emscripten: 2.0.27 -> 3.0.0
Date: Sun, 27 Mar 2022 21:15:22 +0000
Message-ID: <149083.c1080020564@nixpkgs.nixlore.dev>
In-Reply-To: <149083@nixpkgs.nixlore.dev>
References: <149083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149083#issuecomment-1080020564
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 149083` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- emscriptenPackages.json_c
- emscriptenPackages.libxml2
- emscriptenPackages.xmlmirror
- emscriptenPackages.zlib

  1 package built:

- emscripten
