From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] capnproto: add optional deps, cleanup cmakeFlags
Date: Sun, 14 Aug 2022 04:40:01 +0000
Message-ID: <186558.c1214284003@nixpkgs.nixlore.dev>
In-Reply-To: <186558@nixpkgs.nixlore.dev>
References: <186558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186558#issuecomment-1214284003
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 186558` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  3 packages marked as broken and skipped:

- cargo-rr
- rr
- rr-unstable

  5 packages built:

- capnproto
- python310Packages.pycapnp
- sequoia (python310Packages.sequoia)
- python39Packages.pycapnp
- python39Packages.sequoia
