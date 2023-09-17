From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dorion: init
Date: Sun, 17 Sep 2023 23:14:01 +0000
Message-ID: <253572.c1722592836@nixpkgs.nixlore.dev>
In-Reply-To: <253572@nixpkgs.nixlore.dev>
References: <253572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253572#issuecomment-1722592836
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 ```nix
/nix/store/rq0ll828k6v62xicvmlmvaxm9qpg0ahf-dorion.drv' failed with exit code 1;
       last 10 log lines:
       > updateAutotoolsGnuConfigScriptsPhase
       > configuring
       > no configure script, doing nothing
       > building
       > no Makefile or custom buildPhase, doing nothing
       > glibPreInstallPhase
       > glibPreInstallPhase
       > glibPreInstallPhase
       > installing
       > mv: cannot stat 'usr/share/': No such file or directory
       For full logs, run 'nix log /nix/store/rq0ll828k6v62xicvmlmvaxm9qpg0ahf-dorion.drv'.
```
