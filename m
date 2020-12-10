From: "ivankovnatsky" <ivankovnatsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terragrunt: removing terraform dependency to fix the build on Darwin
Date: Thu, 10 Dec 2020 17:34:12 +0000
Message-ID: <106572.c742674633@nixpkgs.nixlore.dev>
In-Reply-To: <106572@nixpkgs.nixlore.dev>
References: <106572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106572#issuecomment-742674633
X-GitHub-Login: ivankovnatsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
❯ nixpkgs-review pr 106572

1 package built:
terragrunt

[nix-shell:~/.cache/nixpkgs-review/pr-106572]$ terragrunt -v
terragrunt version v0.23.40

[nix-shell:~/.cache/nixpkgs-review/pr-106572]$
```
