From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pyyaml: 5.4.1.1 -> 6.0
Date: Thu, 09 Dec 2021 23:31:14 +0000
Message-ID: <145807.c990399149@nixpkgs.nixlore.dev>
In-Reply-To: <145807@nixpkgs.nixlore.dev>
References: <145807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145807#issuecomment-990399149
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would love this for packaging pyocd.

You can just use the older PyYAML, https://github.com/pyocd/pyOCD/commit/aa4ab29cb36140db6c0a9d164fd5d57e6083be6e makes me believe version 6 is not actually required.
