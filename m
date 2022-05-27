From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chafa: 1.8.0 -> 1.10.3
Date: Fri, 27 May 2022 12:51:04 +0000
Message-ID: <174471.r987467538@nixpkgs.nixlore.dev>
In-Reply-To: <174471@nixpkgs.nixlore.dev>
References: <174471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174471#pullrequestreview-987467538
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 174471` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- chafa
- ytfzf

This looks good, `chafa` binary appears to run just fine.

Note this upgrade includes a fix for CVE-2022-1507.

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
