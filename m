From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] act: 0.2.20 -> 0.2.21
Date: Tue, 06 Apr 2021 08:45:37 +0000
Message-ID: <118190.r628721444@nixpkgs.nixlore.dev>
In-Reply-To: <118190@nixpkgs.nixlore.dev>
References: <118190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118190#pullrequestreview-628721444
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/118190#issuecomment-813945407)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-118190]$ ./results/act/bin/act 
Error: stat /home/fab/.cache/nixpkgs-review/pr-118190/.github/workflows: no such file or directory
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
