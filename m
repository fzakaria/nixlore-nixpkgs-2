From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.keep: 2.10 -> 2.10.1
Date: Mon, 22 Feb 2021 18:13:10 +0000
Message-ID: <114019.r595639754@nixpkgs.nixlore.dev>
In-Reply-To: <114019@nixpkgs.nixlore.dev>
References: <114019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114019#pullrequestreview-595639754
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/114019#issuecomment-783565590)
- [x] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-114019]$ ./results/python38Packages.keep/bin/.keep-wrapped --help
Detected fresh installation. Initializing environment in ~/.keep directory
...OK
```

Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
