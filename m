From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: grpc: does not build on aarch64-linux
Date: Mon, 19 Dec 2022 01:32:10 +0000
Message-ID: <205887.c1356957063@nixpkgs.nixlore.dev>
In-Reply-To: <205887@nixpkgs.nixlore.dev>
References: <205887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205887#issuecomment-1356957063
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm that grpc is fixed on aarch64-linux, ~but not google-cloud-cpp~. Fixed in #206798.
