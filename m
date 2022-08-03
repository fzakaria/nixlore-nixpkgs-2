From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-exploit-suggester: init at unstable-2022-04-01
Date: Wed, 03 Aug 2022 19:34:04 +0000
Message-ID: <185034.r1060896410@nixpkgs.nixlore.dev>
In-Reply-To: <185034@nixpkgs.nixlore.dev>
References: <185034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185034#pullrequestreview-1060896410
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package path fits guidelines
- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] `meta.description` is set and fits guidelines
- [x] `meta.license` fits upstream license
- [x] `meta.maintainers` is set
- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/185034#issuecomment-1204388264)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-185034]$ ./results/linux-exploit-suggester/bin/linux-exploit-suggester 

Available information:

Kernel version: 5.15.47
Architecture: x86_64
Distribution: N/A
Distribution version: N/A
[...]
```

Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
