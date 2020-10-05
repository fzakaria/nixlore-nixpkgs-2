From: "MGThePro" <MGThePro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pineapple: init at 1174
Date: Mon, 05 Oct 2020 21:56:47 +0000
Message-ID: <99656.c703910984@nixpkgs.nixlore.dev>
In-Reply-To: <99656@nixpkgs.nixlore.dev>
References: <99656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99656#issuecomment-703910984
X-GitHub-Login: MGThePro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> get a message when launching the application, not sure if this a know issue:
> 
> ```
> 
> (Missing fuses - Missing BOOT0 - Missing BCPKG2-1-Normal-Main - Missing PRODINFO)
> ```

This is normal, running official games requires dumping the keys from a Switch so yuzu can decrypt the game files. Homebrew applications may not need this, but I'm not 100% sure about that.
