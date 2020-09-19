From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dotnetCorePackages.sdk_3_1: 3.1.102 -> 3.1.402
Date: Sat, 19 Sep 2020 14:28:57 +0000
Message-ID: <97803.r492002205@nixpkgs.nixlore.dev>
In-Reply-To: <97803@nixpkgs.nixlore.dev>
References: <97803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97803#pullrequestreview-492002205
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

##### Reviewed points

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package build on x86_64-linux
- [x] executables tested on x86_64-linux
- [x] all depending packages build

##### Possible improvements

You might want to use a more specific commit message, e.g. `dotnetCorePackages.sdk_3_1: fix dependent packages`.
Otherwise it looks good to me.

Reviewed-by: felschr <felschr@users.noreply.github.com>
