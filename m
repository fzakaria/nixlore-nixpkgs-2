From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nix does not fetch packages from the binary cache
Date: Tue, 23 Jun 2020 14:21:13 +0000
Message-ID: <91338.c648184858@nixpkgs.nixlore.dev>
In-Reply-To: <91338@nixpkgs.nixlore.dev>
References: <91338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91338#issuecomment-648184858
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's normally in cache
```
$ nix build /nix/store/al9wk2c1l2j6fdpclj4k9cnxyc4i0k3b-glibc-2.30-dev
[6 copied (41.4 MiB), 8.6 MiB DL]
$
```
