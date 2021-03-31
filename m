From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gotestsum: 1.6.2 -> 1.6.3
Date: Wed, 31 Mar 2021 09:03:24 +0000
Message-ID: <118059.r625057718@nixpkgs.nixlore.dev>
In-Reply-To: <118059@nixpkgs.nixlore.dev>
References: <118059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118059#pullrequestreview-625057718
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/118059#issuecomment-810901705)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-118059]$ ./results/gotestsum/bin/gotestsum -h
Usage:
    ./results/gotestsum/bin/gotestsum [flags] [--] [go test flags]
    ./results/gotestsum/bin/gotestsum [command]
[...]
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
