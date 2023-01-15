From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] resholve: mark it as knownVulnerabilities, allow resholve-utils usage
Date: Sun, 15 Jan 2023 16:47:30 +0000
Message-ID: <210078.r1249288661@nixpkgs.nixlore.dev>
In-Reply-To: <210078@nixpkgs.nixlore.dev>
References: <210078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210078#pullrequestreview-1249288661
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good. I like both attr renames in the latest change (and that doing so reduced the overall diff by a file :)

Thank you.

Result of `nixpkgs-review pr 210078` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- resholve

  12 packages built:

- bash-preexec
- bashup-events32
- bashup-events44
- bats
- git-ftp
- ix
- mons
- msmtp
- packcc
- pdf2odt
- shunit2
- yadm

Reviewed-by: abathur <abathur@users.noreply.github.com>
