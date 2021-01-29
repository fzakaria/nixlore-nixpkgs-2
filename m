From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: 1.4.0 -> 1.4.1
Date: Fri, 29 Jan 2021 01:02:57 +0000
Message-ID: <111062.r578865620@nixpkgs.nixlore.dev>
In-Reply-To: <111062@nixpkgs.nixlore.dev>
References: <111062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111062#pullrequestreview-578865620
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package build (see https://github.com/NixOS/nixpkgs/pull/111062#issuecomment-769500311)
- [ ] all depending packages build
- [x] executables tested on x86_64

```bash
...ew/pr-111062]$ ./results/tailscale/bin/tailscale -h
USAGE
  tailscale subcommand [flags]
[...]
```

Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
