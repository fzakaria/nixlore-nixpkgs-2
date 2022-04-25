From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Conda is out of date
Date: Mon, 25 Apr 2022 00:39:59 +0000
Message-ID: <119832.c1107953712@nixpkgs.nixlore.dev>
In-Reply-To: <119832@nixpkgs.nixlore.dev>
References: <119832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119832#issuecomment-1107953712
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
conda-shell-chrootenv:bhipple@brh-x1cg6:~/src/nixpkgs$ conda-install
PREFIX=/home/bhipple/.conda
installing: python-3.7.3-h0371630_0 ...
Python 3.7.3
installing: ca-certificates-2019.1.23-0 ...
...
installation finished.
conda-shell-chrootenv:bhipple@brh-x1cg6:~/src/nixpkgs$ 
```
Thanks @hhoeflin for the fix, it seems to be working now!
