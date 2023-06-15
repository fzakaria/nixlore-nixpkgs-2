From: "sochotnicky" <sochotnicky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tremotesf: init at 2.4.0
Date: Thu, 15 Jun 2023 06:38:21 +0000
Message-ID: <232488.c1592451613@nixpkgs.nixlore.dev>
In-Reply-To: <232488@nixpkgs.nixlore.dev>
References: <232488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232488#issuecomment-1592451613
X-GitHub-Login: sochotnicky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You can add to your nix configuration and check:
> 
> ```nix
> packages = with pkgs; [
>   (pkgs.callPackage ./tremotesf.nix { })
> ];
> ```
> 
> sorry for not responding.

I do have the package installed and the desktop files show up properly in my environments. That's why I am confused.
