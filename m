From: "kevinmehall" <kevinmehall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] onnxruntime: init at 1.12.1 (resurrected)
Date: Mon, 26 Sep 2022 20:43:24 +0000
Message-ID: <186643.c1258611520@nixpkgs.nixlore.dev>
In-Reply-To: <186643@nixpkgs.nixlore.dev>
References: <186643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186643#issuecomment-1258611520
X-GitHub-Login: kevinmehall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added the python bindings onto a previous iteration of this PR.

https://github.com/NixOS/nixpkgs/pull/155058#issuecomment-1112732343

Now that this version is merged, I've been meaning to reconcile these and upstream my changes. My version also replaces several vendored dependencies with libraries from nixpkgs.
