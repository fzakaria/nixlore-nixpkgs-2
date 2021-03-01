From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst_all_1: Convert into a scope
Date: Mon, 01 Mar 2021 17:28:19 +0000
Message-ID: <114503.c788128493@nixpkgs.nixlore.dev>
In-Reply-To: <114503@nixpkgs.nixlore.dev>
References: <114503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114503#issuecomment-788128493
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should `makeScope` be deprecated? I wrote it before [`makeExtensible`](https://github.com/NixOS/nixpkgs/blob/7e34180cc205d9a0bc425ce72c9b9181a3e0651d/lib/fixed-points.nix#L105) existed.
