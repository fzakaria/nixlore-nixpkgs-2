From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] envoy: update broken deps hashes
Date: Tue, 12 Sep 2023 14:27:14 +0000
Message-ID: <254750.c1715834798@nixpkgs.nixlore.dev>
In-Reply-To: <254750@nixpkgs.nixlore.dev>
References: <254750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254750#issuecomment-1715834798
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

and ofborg got yet another hash:

```
error: hash mismatch in fixed-output derivation '/nix/store/ckvgbpvk61x1hbk7v3hy59l9693qrl31-envoy-1.26.4-deps.tar.gz.drv':
         specified: sha256-d8uj/uZP2bl5BqqzUwTigW61aYDUxeUh4XdWgKp0dcs=
            got:    sha256-l4EKUsUvumNRylPpUDXkFsUPmxAglfnYbk5Qu4+VJvk=
```
