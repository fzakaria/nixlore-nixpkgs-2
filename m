From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _1password-gui: 0.9.5-2 -> 0.9.6
Date: Tue, 01 Dec 2020 16:56:19 +0000
Message-ID: <105589.c736681095@nixpkgs.nixlore.dev>
In-Reply-To: <105589@nixpkgs.nixlore.dev>
References: <105589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105589#issuecomment-736681095
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Works fine now that it's on Electron 11.
> Some minor things with xdg interop but I don't think that's a blocker at the moment:
> 
> ```
> /run/current-system/sw/bin/xdg-open: line 883: x-www-browser: command not found
> ```

Can you do a separate PR with that?
