From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgcli: 3.3.1 -> 3.4.0
Date: Mon, 28 Feb 2022 17:37:52 +0000
Message-ID: <161292.c1054500648@nixpkgs.nixlore.dev>
In-Reply-To: <161292@nixpkgs.nixlore.dev>
References: <161292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161292#issuecomment-1054500648
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes I'm testing on NixOS.
Locally building and running the v3.3.1 (the current derivation on master) works fine indeed.

```session
$ /nix/store/q2apdivgp3phnya72r034szw6ddn770j-pgcli-3.3.1/bin/pgcli --version
Version: 3.3.1
```
EDIT: ah but that's with Py39
