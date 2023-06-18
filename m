From: "SebRut" <SebRut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.css-inlline: 0.9.0 -> 0.10.0
Date: Sun, 18 Jun 2023 06:51:18 +0000
Message-ID: <238286.c1595995421@nixpkgs.nixlore.dev>
In-Reply-To: <238286@nixpkgs.nixlore.dev>
References: <238286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238286#issuecomment-1595995421
X-GitHub-Login: SebRut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

##### Reviewed points

- [x] package version fits guidelines
- [x] package build on x86_64-linux
- [x] all depending packages build

---

Result of `nixpkgs-review pr 238286` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built:

- python310Packages.css-inline
- python310Packages.css-inline.dist
- python311Packages.css-inline
- python311Packages.css-inline.dist

##### Comments

Also updates python 3.11 packages obviously so title and commit msg are a bit off, but I guess that's fine for python packages?
