From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postiats-utilities: 2.0.1 -> 2.1.1
Date: Thu, 19 Aug 2021 01:22:09 +0000
Message-ID: <134450.r733473409@nixpkgs.nixlore.dev>
In-Reply-To: <134450@nixpkgs.nixlore.dev>
References: <134450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134450#pullrequestreview-733473409
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Change looks good

Builds, starts

```
[nix-shell:~/.cache/nixpkgs-review/pr-134450]$ results/postiats-utilities/bin/pats-which bash
WARNING: the `PATSHOME` environment variable isn't set.
WARNING: the `PATSCONTRIB` environment variable isn't set.
Not found.
```

Reviewed-by: davidak <davidak@users.noreply.github.com>
