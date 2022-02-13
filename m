From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab: 14.7.1 -> 14.7.2
Date: Sun, 13 Feb 2022 20:54:55 +0000
Message-ID: <159559.c1038422590@nixpkgs.nixlore.dev>
In-Reply-To: <159559@nixpkgs.nixlore.dev>
References: <159559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159559#issuecomment-1038422590
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
trace: warning: The option `services.redis.enable' defined in `/home/hexa/git/nixos/master/nixos/modules/services/misc/gitlab.nix' has been renamed to `services.redis.servers..enable'.
```

The tests should be updated as time permits.
