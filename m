From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bmake: fix build on darwin
Date: Wed, 26 May 2021 14:00:55 +0000
Message-ID: <124497.c848794970@nixpkgs.nixlore.dev>
In-Reply-To: <124497@nixpkgs.nixlore.dev>
References: <124497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124497#issuecomment-848794970
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

x86_64-darwin works:

```
$ nix-build -A bmake
/nix/store/amgml0jqkgghjn4772wkyfpfnagf3mdl-bmake-20200902
```
