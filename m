From: "unclechu" <unclechu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam segfaults on specific hardware (though it works under Fedora)
Date: Mon, 21 Sep 2020 09:24:49 +0000
Message-ID: <98362.c696001566@nixpkgs.nixlore.dev>
In-Reply-To: <98362@nixpkgs.nixlore.dev>
References: <98362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98362#issuecomment-696001566
X-GitHub-Login: unclechu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It starts with this one:
```
Loaded SDL version 2.0.13-5919606
Installing breakpad exception handler for appid(steam)/version(1599174997)
STEAM_RUNTIME_HEAVY: ./steam-runtime-heavy
Steam: An X Error occurred
X Error of failed request:  BadMatch (invalid parameter attributes)
Major opcode of failed request:  1 (X_CreateWindow)
Serial number of failed request:  57
xerror_handler: X failed, continuing
Steam: An X Error occurred
```
*P.S. Accidentally closed the issue and reopened it.*
