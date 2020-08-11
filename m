From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python35Packages.pandas: fix build
Date: Tue, 11 Aug 2020 21:32:13 +0000
Message-ID: <95217.c672290320@nixpkgs.nixlore.dev>
In-Reply-To: <95217@nixpkgs.nixlore.dev>
References: <95217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95217#issuecomment-672290320
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[14:31:58] jon@jon-desktop /home/jon/projects/nixpkgs (fix-pandas-py3.5)
$ NIX_BUILD_CORES=16 nix-build -A python35Packages.pandas
/nix/store/5w5178ax15hqjd3gxr1rh7karm1z1zsf-python3.5-pandas-0.25.3
```
