From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtksourceview4: 4.8.0 -> 4.8.1
Date: Mon, 15 Mar 2021 02:11:46 +0000
Message-ID: <114981.c799042784@nixpkgs.nixlore.dev>
In-Reply-To: <114981@nixpkgs.nixlore.dev>
References: <114981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114981#issuecomment-799042784
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any idea what these aarch64 errors are? https://gist.github.com/r-rmcgibbo/3fe3a3656d2a163f408fb448d3d4fa7e

They seem to be causing a nontrivial number of downstream errors, and the error is reproduced on hydra: https://hydra.nixos.org/job/nixpkgs/trunk/gtksourceview4.aarch64-linux
