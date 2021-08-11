From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buf: 0.46.0 -> 0.49.0
Date: Wed, 11 Aug 2021 07:29:55 +0000
Message-ID: <132426.c896570962@nixpkgs.nixlore.dev>
In-Reply-To: <132426@nixpkgs.nixlore.dev>
References: <132426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132426#issuecomment-896570962
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get a different hash for this tag :thinking: 

```
From https://github.com/bufbuild/buf
 * tag               v0.48.2    -> FETCH_HEAD
Switched to a new branch 'fetchgit'
Enumerating objects: 1719, done.
Counting objects: 100% (1719/1719), done.
Compressing objects: 100% (1356/1356), done.
Writing objects: 100% (1719/1719), done.
Total 1719 (delta 386), reused 1321 (delta 0), pack-reused 0
Enumerating objects: 1719, done.
Nothing new to pack.
error: hash mismatch in fixed-output derivation '/nix/store/2fjccw2k7jmkksyzrwkiszhxbhzwgbbf-source.drv':
         specified: sha256-+l7CDqOq2S48tJqcmy60Yi6KaFnj1foQwA2rM2ISfTU=
            got:    sha256-sMWklO0g44Y5Apdz2bQA4PW0ZXsr9+Tvuw2Ce3t4WoQ=
```
