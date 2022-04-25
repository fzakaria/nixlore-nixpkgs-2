From: "leiserfg" <leiserfg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: krita 5.0.2: fails to build
Date: Mon, 25 Apr 2022 07:34:15 +0000
Message-ID: <170091.c1108185276@nixpkgs.nixlore.dev>
In-Reply-To: <170091@nixpkgs.nixlore.dev>
References: <170091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170091#issuecomment-1108185276
X-GitHub-Login: leiserfg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using  the "https://nixos.org/channels/nixpkgs-unstable"  and just updated it, and I get this:
```console
nix-env -i krita
installing 'krita-5.0.2'
this derivation will be built:
  /nix/store/phqfm6gn6k7ql57i27ypmnvdxmz21q03-krita-5.0.2.drv
  ....
 ```


> If you rely on channels, you might want to watch https://nixpk.gs/pr-tracker.html?pr=170108

So, that means the PR is not in that channel yet? If it's that, good to know, didn't know that tool.
