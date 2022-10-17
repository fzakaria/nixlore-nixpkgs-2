From: "vlinkz" <vlinkz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polymc: mark knownVulnerabilities OVE-20221017-0001
Date: Mon, 17 Oct 2022 22:03:06 +0000
Message-ID: <196476.c1281550491@nixpkgs.nixlore.dev>
In-Reply-To: <196476@nixpkgs.nixlore.dev>
References: <196476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196476#issuecomment-1281550491
X-GitHub-Login: vlinkz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building shows error correctly
```
error: Package ‘polymc-1.4.2’ in /nix/store/648nsmcj06ap6s7qgqbbgv8nsan0qp5z-source/pkgs/games/polymc/default.nix:64 is marked as insecure, refusing to evaluate.


       Known issues:
        - OVE-20221017-0001
    ...
```
