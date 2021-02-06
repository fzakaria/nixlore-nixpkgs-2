From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sensu-go-agent: 6.1.2 -> 6.2.3
Date: Sat, 06 Feb 2021 11:53:28 +0000
Message-ID: <111838.r584870091@nixpkgs.nixlore.dev>
In-Reply-To: <111838@nixpkgs.nixlore.dev>
References: <111838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111838#pullrequestreview-584870091
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package build (see https://github.com/NixOS/nixpkgs/pull/111838#issuecomment-774460764)
- [ ] all depending packages build
- [x] library tested on x86_64

```bash
...ew/pr-111838]$ ./results/sensu-go-cli/bin/sensuctl version
sensuctl version 6.2.3+ce, community edition, build 3a1ac58, built with go1.15.7
```

Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
