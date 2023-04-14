From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: remove aligned_alloc hack on Darwin
Date: Fri, 14 Apr 2023 22:06:37 +0000
Message-ID: <226089.c1509337458@nixpkgs.nixlore.dev>
In-Reply-To: <226089@nixpkgs.nixlore.dev>
References: <226089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226089#issuecomment-1509337458
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, sorry, I meant `gcc`:

```
$ nix build github:eliasnaur/nixpkgs/master#gcc --system x86_64-darwin
```
