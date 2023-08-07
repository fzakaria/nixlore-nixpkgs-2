From: "ic4-y" <ic4-y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: helmfile does not recognize helm plugins
Date: Mon, 07 Aug 2023 20:13:50 +0000
Message-ID: <217768.c1668510007@nixpkgs.nixlore.dev>
In-Reply-To: <217768@nixpkgs.nixlore.dev>
References: <217768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217768#issuecomment-1668510007
X-GitHub-Login: ic4-y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yurrriq just read through this, what exactly is the actual solution to this issue? Just get the new `helmfile-wrapped` derivation instead of `helmfile`? Or do I have to wrap my own `helmfile` like suggested in https://github.com/NixOS/nixpkgs/pull/231312#issuecomment-1557592291 ?
