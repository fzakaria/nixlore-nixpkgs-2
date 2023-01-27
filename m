From: "markus1189" <markus1189@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_error:_Package_=E2=80=98python-2.7.18.6=E2=80=99_in_cpython?= =?utf-8?q?/2.7/default.nix:341_is_marked_as_insecure,_refusing_to_evaluat?= =?utf-8?q?e.?=
Date: Fri, 27 Jan 2023 14:43:28 +0000
Message-ID: <210098.c1406597665@nixpkgs.nixlore.dev>
In-Reply-To: <210098@nixpkgs.nixlore.dev>
References: <210098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210098#issuecomment-1406597665
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abeforgit Thanks for the tip about nix-tree!

I used:

```
nix run github:utdemir/nix-tree -- /nix/var/nix/profiles/system
```
