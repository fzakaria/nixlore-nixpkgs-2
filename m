From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] todoman: 3.9.0 -> 4.0.0
Date: Thu, 26 Aug 2021 17:25:13 +0000
Message-ID: <125901.r739750295@nixpkgs.nixlore.dev>
In-Reply-To: <125901@nixpkgs.nixlore.dev>
References: <125901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125901#pullrequestreview-739750295
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Changes look good

Builds, starts

```
[nix-shell:~/.cache/nixpkgs-review/pr-125901]$ results/todoman/bin/todo 
Error: No configuration file found.


For details on the configuration format and a sample file, see
https://todoman.rtfd.org/en/latest/configure.html

[nix-shell:~/.cache/nixpkgs-review/pr-125901]$ results/todoman/bin/todo --version
todoman, version 4.0.0

```

Reviewed-by: davidak <davidak@users.noreply.github.com>
