From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] typos: 1.16.13 -> 1.16.14
Date: Tue, 26 Sep 2023 11:32:40 +0000
Message-ID: <257303.c1735352815@nixpkgs.nixlore.dev>
In-Reply-To: <257303@nixpkgs.nixlore.dev>
References: <257303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257303#issuecomment-1735352815
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM, it scans nixpkgs in 2.5 seconds

---

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package build on x86_64-linux
- [x] executables tested on x86_64-linux
- [x] all depending packages build
- [x] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed
- [x] patches that are remotely available are fetched rather than vendored

---

Result of `nixpkgs-review pr 257303` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- typos
