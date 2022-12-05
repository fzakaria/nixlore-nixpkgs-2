From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crosvm: warn that NIX_CFLAGS_COMPILE will break the build
Date: Mon, 05 Dec 2022 22:47:13 +0000
Message-ID: <204694.c1338283173@nixpkgs.nixlore.dev>
In-Reply-To: <204694@nixpkgs.nixlore.dev>
References: <204694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204694#issuecomment-1338283173
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, it is sad that `buildRustPackage` does not allow [`finalAttrs`](https://github.com/NixOS/nixpkgs/pull/119942).  :frowning_face: :frowning_face: :frowning_face:
