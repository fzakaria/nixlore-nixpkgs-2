From: "arkivm" <arkivm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] intel-cmt-cat: 4.2.0 -> 4.3.0
Date: Wed, 08 Dec 2021 22:45:22 +0000
Message-ID: <149258.c989287964@nixpkgs.nixlore.dev>
In-Reply-To: <149258@nixpkgs.nixlore.dev>
References: <149258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149258#issuecomment-989287964
X-GitHub-Login: arkivm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

works fine. the missing `membw` is not part of `out/bin` as well. https://github.com/intel/intel-cmt-cat/commit/f1da0d6a79b26ed15f8c905bca55a21f0a726c7d#diff-70ef2524d2cc66dfdd5b7a790bf65b302adf34cd9f4210752a14d3c5e3072b22
