From: "ndl" <ndl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.tensorflowWithCuda: fix build
Date: Sat, 27 Nov 2021 18:16:18 +0000
Message-ID: <147509.r817151037@nixpkgs.nixlore.dev>
In-Reply-To: <147509@nixpkgs.nixlore.dev>
References: <147509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147509#pullrequestreview-817151037
X-GitHub-Login: ndl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The changes LGTM, the package builds, imports and works fine locally with CUDA-compatible GPU on Linux (= trains a simple Keras model). Thanks for the fix!

Reviewed-by: ndl <ndl@users.noreply.github.com>
