From: "prehonor" <prehonor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openssh-8.8p1 test failed for Unsafe (group or world writable) directory permissions found: /tmp
Date: Thu, 02 Dec 2021 03:10:27 +0000
Message-ID: <148106.c984251924@nixpkgs.nixlore.dev>
In-Reply-To: <148106@nixpkgs.nixlore.dev>
References: <148106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148106#issuecomment-984251924
X-GitHub-Login: prehonor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `nix.useSandbox = false` this is the issue
> 
> You can either remove that line or change the permissions of tmp to try to fix the issue

Thank you ！！！
