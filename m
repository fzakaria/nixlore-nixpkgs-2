From: "lo-yak" <lo-yak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DaVinci Resolve Studio 18 Beta
Date: Thu, 16 Mar 2023 09:13:41 +0000
Message-ID: <169901.c1471573524@nixpkgs.nixlore.dev>
In-Reply-To: <169901@nixpkgs.nixlore.dev>
References: <169901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169901#issuecomment-1471573524
X-GitHub-Login: lo-yak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I'm new to nix, when I try to install davinci 17 with nix-env, i get

```
error: Package ‘python-2.7.18.6’ in /nix/store/b5bg344zj2mbf0cgwnizfngw41wk9795-nixpkgs/nixpkgs/pkgs/development/interpreters/python/cpython/2.7/default.nix:330 is marked as insecure, refusing to evaluate.


       Known issues:
        - Python 2.7 has reached its end of life after 2020-01-01. See https://www.python.org/doc/sunset-python-2/.
```

Now, is it safe to allow it and use it anyway or it'd be better to not?
