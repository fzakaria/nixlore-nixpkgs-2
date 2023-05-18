From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.xtensor-python: 0.25.1 -> 0.26.1
Date: Thu, 18 May 2023 00:43:59 +0000
Message-ID: <225904.c1552256478@nixpkgs.nixlore.dev>
In-Reply-To: <225904@nixpkgs.nixlore.dev>
References: <225904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225904#issuecomment-1552256478
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 225904 --extra-nixpkgs-config '{ cudaCapabilities = [ "8.6" ]; cudaSupport = true; }'` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built:

- krita
- python310Packages.xtensor-python
- python311Packages.xtensor-python
- xsimd
- xtensor
