From: "i077" <i077@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] ldc: 1.24.0 -> 1.25.1 update (fixes broken) ldc and enable dub to build with alternative D compilers
Date: Thu, 04 Mar 2021 03:16:15 +0000
Message-ID: <115028.c790255581@nixpkgs.nixlore.dev>
In-Reply-To: <115028@nixpkgs.nixlore.dev>
References: <115028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115028#issuecomment-790255581
X-GitHub-Login: i077
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI: Your commit messages should also be in the form
```
package: short description of change

[Optional longer description of change]
```
and specifically the commit that bumps ldc's version should have a message `ldc: 1.24.0 -> 1.25.1`.

See [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md) for more info.
