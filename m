From: "tervis-unikie" <tervis-unikie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dtc: fix static building on aarch64
Date: Thu, 30 Jun 2022 09:18:29 +0000
Message-ID: <174266.c1170974749@nixpkgs.nixlore.dev>
In-Reply-To: <174266@nixpkgs.nixlore.dev>
References: <174266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174266#issuecomment-1170974749
X-GitHub-Login: tervis-unikie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe something else changed in the meantime that broke it?

This has been the result of static building on x86_64 earlier too, it's not introduced by my patch.
However, if my patches to upstream will be accepted, they will also fix this issue.
