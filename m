From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tfsec: 0.39.6 -> 0.39.8
Date: Wed, 17 Mar 2021 22:12:35 +0000
Message-ID: <116656.r614829154@nixpkgs.nixlore.dev>
In-Reply-To: <116656@nixpkgs.nixlore.dev>
References: <116656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116656#pullrequestreview-614829154
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```bash
...ew/pr-116656]$ ./results/tfsec/bin/tfsec -v
0.39.8
...ew/pr-116656]$ ./results/tfsec/bin/tfsec

  times
  ------------------------------------------
  disk i/o             256.617384ms
  parsing HCL          0s
  evaluating values    0s
  [...]
```

Update looks good to me

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
