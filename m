From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cbc: enable threads and switch to openblas
Date: Sun, 09 Jan 2022 21:54:06 +0000
Message-ID: <154160.c1008431034@nixpkgs.nixlore.dev>
In-Reply-To: <154160@nixpkgs.nixlore.dev>
References: <154160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154160#issuecomment-1008431034
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After undoing my ill-fated attempt to bump abseil:

Result of `nixpkgs-review pr 154160` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built:

- cbc
- or-tools
- python310Packages.ortools
- python39Packages.ortools
