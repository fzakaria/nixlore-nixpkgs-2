From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/thelounge: add test
Date: Sun, 16 Jan 2022 20:50:15 +0000
Message-ID: <154388.r853754003@nixpkgs.nixlore.dev>
In-Reply-To: <154388@nixpkgs.nixlore.dev>
References: <154388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154388#pullrequestreview-853754003
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the test fails here and in ofborg with a rather strange error:
```
/build/.attr-1: line 4: node: command not found
builder for '/nix/store/b5nfa0lyc6gy8l0zdwxmwdi4in627w6x-thelounge-4.3.0.drv' failed with exit code 127
```
