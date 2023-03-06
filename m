From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ginkgo: fix darwin tests
Date: Mon, 06 Mar 2023 07:20:06 +0000
Message-ID: <219793.c1455579522@nixpkgs.nixlore.dev>
In-Reply-To: <219793@nixpkgs.nixlore.dev>
References: <219793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219793#issuecomment-1455579522
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * fix Darwin tests by allowing local networking

Why is this necessary? Hydra did not report any failures: https://hydra.nixos.org/job/nixpkgs/trunk/ginkgo.x86_64-darwin
