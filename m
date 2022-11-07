From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] metasploit: 6.2.24 -> 6.2.25
Date: Mon, 07 Nov 2022 08:50:35 +0000
Message-ID: <199934.c1305276995@nixpkgs.nixlore.dev>
In-Reply-To: <199934@nixpkgs.nixlore.dev>
References: <199934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199934#issuecomment-1305276995
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The "Checking EditorConfig / tests" check indicates trailing whitespace:

> pkgs/tools/security/metasploit/gemset.nix:
> 	1346: Trailing whitespace
> 
> 1 errors found
> Error: Process completed with exit code 123.
