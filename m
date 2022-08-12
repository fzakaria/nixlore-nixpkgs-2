From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tautulli: 2.10.2 -> 2.10.4
Date: Fri, 12 Aug 2022 20:01:00 +0000
Message-ID: <186139.c1213469467@nixpkgs.nixlore.dev>
In-Reply-To: <186139@nixpkgs.nixlore.dev>
References: <186139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186139#issuecomment-1213469467
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When trying to run it from inside nixpkgs-review environment I get following message:
```
Cannot write to the data directory: /nix/store/klrd7jahhr24jsbyxq8nal4q3bjav5pd-Tautulli-2.10.3/libexec/tautulli. Exiting...
``` 
Is this because of nixpkgs-review or intentional?
