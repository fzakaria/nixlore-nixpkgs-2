From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasmtime: 0.35.2 -> 0.36.0
Date: Thu, 21 Apr 2022 07:31:31 +0000
Message-ID: <169544.c1104816659@nixpkgs.nixlore.dev>
In-Reply-To: <169544@nixpkgs.nixlore.dev>
References: <169544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169544#issuecomment-1104816659
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As described in https://github.com/NixOS/nixpkgs/pull/166965#issuecomment-1099904410, wasmtime revision b1dfe5835a74662f46bb57e656648df79061e0fa builds and links in darwin x86_64.

I just realized b1dfe5835a74662f46bb57e656648df79061e0fa is not included in wasmtime 0.36.0.

We will have to wait for another release that includes it.
