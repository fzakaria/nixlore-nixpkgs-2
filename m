From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcint: 4.4.6 -> 5.0.0
Date: Tue, 07 Dec 2021 19:20:28 +0000
Message-ID: <149320.c988201877@nixpkgs.nixlore.dev>
In-Reply-To: <149320@nixpkgs.nixlore.dev>
References: <149320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149320#issuecomment-988201877
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing, updating this would break ``pyscf``, the main reason this package is in ``nixpkgs``. Waiting on ``python3Packges.pyscf`` to support later versions of libcint.
