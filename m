From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncgopher: 0.1.5 -> 0.2.0
Date: Tue, 16 Feb 2021 10:59:56 +0000
Message-ID: <113286.r591113063@nixpkgs.nixlore.dev>
In-Reply-To: <113286@nixpkgs.nixlore.dev>
References: <113286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113286#pullrequestreview-591113063
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package build (see https://github.com/NixOS/nixpkgs/pull/113286#issuecomment-779759886)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-113286]$ ./results/ncgopher/bin/ncgopher -V
ncgopher 0.2.0
...ew/pr-113286]$ ./results/ncgopher/bin/ncgopher
Looking for config file /home/nixda/.config/ncgopher/config.toml
Looking for bookmarks file "/home/nixda/.config/ncgopher/bookmarks"
Reading bookmarks...
[...]
```

Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
