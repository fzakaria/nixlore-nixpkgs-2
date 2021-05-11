From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] findomain: 4.1.0 -> 4.1.1
Date: Tue, 11 May 2021 07:05:13 +0000
Message-ID: <122523.r656350648@nixpkgs.nixlore.dev>
In-Reply-To: <122523@nixpkgs.nixlore.dev>
References: <122523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122523#pullrequestreview-656350648
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/122523#issuecomment-837952348)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-122523]$ ./results/findomain/bin/findomain -t nixos.org
[...]
nixos.org
channels.nixos.org
discourse.nixos.org
[...]           
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
