From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nimble refresh throws errors about invalid certificates
Date: Thu, 17 Nov 2022 01:28:18 +0000
Message-ID: <201456.c1317925145@nixpkgs.nixlore.dev>
In-Reply-To: <201456@nixpkgs.nixlore.dev>
References: <201456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201456#issuecomment-1317925145
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm weird I can't seem to reproduce this:
```
> nix shell nixpkgs#nim -c nimble refresh
Downloading Official package list
    Success Package list downloaded.
```
Am I missing something?
