From: "Atry" <Atry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module system: detect and report erroneous diamond dependency
Date: Mon, 08 May 2023 02:33:03 +0000
Message-ID: <215496.c1537654427@nixpkgs.nixlore.dev>
In-Reply-To: <215496@nixpkgs.nixlore.dev>
References: <215496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215496#issuecomment-1537654427
X-GitHub-Login: Atry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the hashed file name approach works as expected and is consistent with other Nix practices, for example, having different paths of the same version of `glibc` with different settings.
