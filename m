From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.chardet: 3.0.4 -> 4.0.0
Date: Mon, 22 Mar 2021 18:07:09 +0000
Message-ID: <117258.c804279851@nixpkgs.nixlore.dev>
In-Reply-To: <117258@nixpkgs.nixlore.dev>
References: <117258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117258#issuecomment-804279851
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was expected:

```bash
$ nix-env -f /home/nix-pkg/.cache/nixpkgs-review/pr-117258/nixpkgs -qaP --xml --out-path --show-trace --meta
3388 packages updated:
```
