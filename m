From: "jiegec" <jiegec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openbbterminal: init at 2.1.0
Date: Tue, 10 Jan 2023 08:02:25 +0000
Message-ID: <209882.c1376867170@nixpkgs.nixlore.dev>
In-Reply-To: <209882@nixpkgs.nixlore.dev>
References: <209882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209882#issuecomment-1376867170
X-GitHub-Login: jiegec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Got error running `nixpkgs-review`:

```
error: undefined variable 'GitPython'

       at /home/jiegec/.cache/nixpkgs-review/pr-209882/nixpkgs/pkgs/applications/finance/openbbterminal/default.nix:1041:5:

         1040|     FundamentalAnalysis
         1041|     GitPython
             |     ^
         1042|     jinja2
(use '--show-trace' to show detailed location information)
```
