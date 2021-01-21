From: "pjjw" <pjjw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpython: fix extensions when using a musl toolchain
Date: Thu, 21 Jan 2021 23:14:10 +0000
Message-ID: <110293.c765001413@nixpkgs.nixlore.dev>
In-Reply-To: <110293@nixpkgs.nixlore.dev>
References: <110293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110293#issuecomment-765001413
X-GitHub-Login: pjjw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GrahamcOfBorg build pkgsMusl.python39Packages.bootstrapped-pip

and then compare to hydra for the broken one.
