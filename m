From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bear: 3.0.9 -> 3.0.10
Date: Wed, 24 Mar 2021 14:08:37 +0000
Message-ID: <117413.r619763772@nixpkgs.nixlore.dev>
In-Reply-To: <117413@nixpkgs.nixlore.dev>
References: <117413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117413#pullrequestreview-619763772
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/117413#issuecomment-805851122)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-117413]$ ./results/bear/bin/bear --verbose --
[15:07:37.892753, br, 26853] bear: 3.0.10
[15:07:37.892853, br, 26853] arguments: ["./results/bear/bin/bear", "--verbose", "--"]
[15:07:37.892933, br, 26853] environment: ["HOST_PATH=/nix/store
[...]
```

Update looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
