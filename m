From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lock-kernel-modules: use `udevadm settle`
Date: Thu, 16 Sep 2021 04:39:26 +0000
Message-ID: <138001.c920569562@nixpkgs.nixlore.dev>
In-Reply-To: <138001@nixpkgs.nixlore.dev>
References: <138001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138001#issuecomment-920569562
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Only seeing this after it was merged - I definitely think we should add a few lines of documentation next to the `udevadm settle` call to explain *why* we are doing this.
