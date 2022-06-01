From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ascii-image-converter: 1.11.0 -> 1.12.0
Date: Wed, 01 Jun 2022 17:41:18 +0000
Message-ID: <175737.r992446800@nixpkgs.nixlore.dev>
In-Reply-To: <175737@nixpkgs.nixlore.dev>
References: <175737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175737#pullrequestreview-992446800
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/175737#issuecomment-1143939936)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
nixpkgs-review/pr-175737]$ ./results/ascii-image-converter/bin/ascii-image-converter 
Error: Need at least 1 input path/url
Use the -h flag for more info
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
