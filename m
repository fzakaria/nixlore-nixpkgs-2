From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.einops: fixed tests
Date: Sun, 09 Jan 2022 00:22:12 +0000
Message-ID: <152291.c1008194561@nixpkgs.nixlore.dev>
In-Reply-To: <152291@nixpkgs.nixlore.dev>
References: <152291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152291#issuecomment-1008194561
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tests seem to hang on test_torch_layer on ofborg and in my local tests. It seems like all tests are passing within 3m on the upstream github actions CI.
