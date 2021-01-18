From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: 'i686-linux' with features {} is required [...] but I am a 'x86_64-linux'
Date: Mon, 18 Jan 2021 06:08:37 +0000
Message-ID: <109661.c762006158@nixpkgs.nixlore.dev>
In-Reply-To: <109661@nixpkgs.nixlore.dev>
References: <109661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109661#issuecomment-762006158
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

do you have any overlays?
```
[22:08:08] jon@jon-desktop /home/jon/projects/nixpkgs (master)
$ git pull
Already up to date.
[22:08:28] jon@jon-desktop /home/jon/projects/nixpkgs (master)
$ nix-build -A steam
/nix/store/gh75yn9mamdp4368ydpm44w8zxg8fbm4-steam
```
