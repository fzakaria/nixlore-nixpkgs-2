From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jupyterhub, jupyter-telemetry: 1.0.0 -> 1.1.0, init at 0.1.0
Date: Fri, 07 Aug 2020 18:30:23 +0000
Message-ID: <94866.r463520145@nixpkgs.nixlore.dev>
In-Reply-To: <94866@nixpkgs.nixlore.dev>
References: <94866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94866#pullrequestreview-463520145
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
  ERROR: Package 'jupyter-telemetry' requires a different Python: 2.7.18 not in '>=3.5'
  builder for '/nix/store/27242kazi4zb78481lhgxfxvhhd4j590-python2.7-jupyter_telemetry-0.1.0.drv' failed with exit code 1
cannot build derivation '/nix/store/0dsj3sfaaxq1jwpnxgplnj5il1566r7k-env.drv': 1 dependencies couldn't be built
[10 built (1 failed), 271 copied (570.2 MiB), 101.9 MiB DL]
error: build of '/nix/store/0dsj3sfaaxq1jwpnxgplnj5il1566r7k-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/94866
1 package failed to build:
python27Packages.jupyter-telemetry
```
