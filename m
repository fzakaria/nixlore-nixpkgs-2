From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playwright: init at 1.22.0
Date: Wed, 08 Jun 2022 16:57:43 +0000
Message-ID: <171577.c1150164845@nixpkgs.nixlore.dev>
In-Reply-To: <171577@nixpkgs.nixlore.dev>
References: <171577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171577#issuecomment-1150164845
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Umm..?
```
[nix-shell:~/.cache/nixpkgs-review/rev-b7e7175bb2c5cf8e68266c6163c55c11f33097a4]$ playwright
/nix/store/1py2chwr13pkzq3w41wakbdnr8fnls1q-python3.10-playwright-1.22.0/lib/python3.10/site-packages/playwright/driver/playwright.sh: line 3: /nix/store/1py2chwr13pkzq3w41wakbdnr8fnls1q-python3.10-playwright-1.22.0/lib/python3.10/site-packages/playwright/driver/node: No such file or directory
 
[nix-shell:~/.cache/nixpkgs-review/rev-b7e7175bb2c5cf8e68266c6163c55c11f33097a4]$ playwright --help
/nix/store/1py2chwr13pkzq3w41wakbdnr8fnls1q-python3.10-playwright-1.22.0/lib/python3.10/site-packages/playwright/driver/playwright.sh: line 3: /nix/store/1py2chwr13pkzq3w41wakbdnr8fnls1q-python3.10-playwright-1.22.0/lib/python3.10/site-packages/playwright/driver/node: No such file or directory
 
```
