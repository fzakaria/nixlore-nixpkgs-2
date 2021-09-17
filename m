From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deno: 1.13.2 -> 1.14.0
Date: Fri, 17 Sep 2021 01:25:12 +0000
Message-ID: <137986.c921377741@nixpkgs.nixlore.dev>
In-Reply-To: <137986@nixpkgs.nixlore.dev>
References: <137986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137986#issuecomment-921377741
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 137986` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- deno

---

Also got correct version:
```
[nix-shell:~/.cache/nixpkgs-review/pr-137986-2]$ deno --version
deno 1.14.0 (release, x86_64-unknown-linux-gnu)
v8 9.4.146.15
typescript 4.4.2
```
