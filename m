From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] findomain: 4.1.1 -> 4.2.0
Date: Fri, 14 May 2021 11:09:12 +0000
Message-ID: <122724.r659742683@nixpkgs.nixlore.dev>
In-Reply-To: <122724@nixpkgs.nixlore.dev>
References: <122724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122724#pullrequestreview-659742683
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/122724#issuecomment-841177064)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-122724]$ ./results/findomain/bin/findomain -t nixos.org

Target ==> nixos.org
[...]
mobile.nixos.org
tarballs-test.nixos.org
tarballs.nixos.org
channels.nixos.org
www-test.nixos.org
[...]           
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
