From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.numpy: 1.20.3 -> 1.21.1
Date: Thu, 05 Aug 2021 19:03:41 +0000
Message-ID: <132754.c893711610@nixpkgs.nixlore.dev>
In-Reply-To: <132754@nixpkgs.nixlore.dev>
References: <132754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132754#issuecomment-893711610
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`_cvtmask32_u32` seems to be a gcc AVX512 intrinsic (though clang seems to have it too if you dig enough)
