From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sickgear: 0.25.40 -> 0.25.44
Date: Mon, 22 Aug 2022 06:13:20 +0000
Message-ID: <183847.c1221888596@nixpkgs.nixlore.dev>
In-Reply-To: <183847@nixpkgs.nixlore.dev>
References: <183847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183847#issuecomment-1221888596
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rembo10 Unfortunately fails to start
```
[nix-shell:~/.cache/nixpkgs-review/pr-183847]$ ./results/sickgear/bin/sickgear 
Python 3.10.6 detected.
Sorry, SickGear requires a Python version 2. 7. 9 - 2. 7. 18, 3. 7. 1 - 3. 8. 13, 3. 9. 0 - 3. 9. 2, 3. 9. 4 - 3. 9. 13, 3. 10. 0 - 3. 10. 5
```
