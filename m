From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: *FlagsArray do not work as people expect them to
Date: Sat, 06 Feb 2021 08:19:12 +0000
Message-ID: <112054.c774423729@nixpkgs.nixlore.dev>
In-Reply-To: <112054@nixpkgs.nixlore.dev>
References: <112054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112054#issuecomment-774423729
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is not ignored in general for other packages i.e. glow:

```
nix-shell -p glow --run 'glow --version'
```
