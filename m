From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] muparser: 2.2.3 -> 2.3.2
Date: Fri, 17 Dec 2021 18:33:43 +0000
Message-ID: <150912.c996934358@nixpkgs.nixlore.dev>
In-Reply-To: <150912@nixpkgs.nixlore.dev>
References: <150912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150912#issuecomment-996934358
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added openmp from default `llvmPackages` version. Once https://github.com/NixOS/nixpkgs/issues/79818 is fixed we should update it not to pull potentially mismatching `openmp`.
