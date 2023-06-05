From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] himalaya: 0.7.3 -> 0.8.0
Date: Mon, 05 Jun 2023 09:13:29 +0000
Message-ID: <235855.c1576427828@nixpkgs.nixlore.dev>
In-Reply-To: <235855@nixpkgs.nixlore.dev>
References: <235855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235855#issuecomment-1576427828
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Code looks okay. Builds as well.

```sh-session
$ nix build github:soywod/nixpkgs/himalaya-v0.8.0#himalaya
$ result/bin/himalaya --version
himalaya 0.8.0
```
