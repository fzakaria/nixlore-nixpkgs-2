From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tarsum: init
Date: Wed, 04 Aug 2021 07:25:49 +0000
Message-ID: <132626.c892430270@nixpkgs.nixlore.dev>
In-Reply-To: <132626@nixpkgs.nixlore.dev>
References: <132626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132626#issuecomment-892430270
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth Should `tarsum` be moved to a package so it is evaled/built on ofborg/hydra? It seems a bit odd that we're treating it like a script instead of a binary?
