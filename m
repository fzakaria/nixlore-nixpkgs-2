From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: conservative undefined variables
Date: Mon, 26 Jul 2021 15:14:11 +0000
Message-ID: <130607.c886791431@nixpkgs.nixlore.dev>
In-Reply-To: <130607@nixpkgs.nixlore.dev>
References: <130607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130607#issuecomment-886791431
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the testing I had a full Hydra rebuild in mind (say, just for x86_64-linux).  That's quite expensive to do for every commit, so I'd optimistically try that at least in some batches.
