From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clojure: 1.10.3.1082 -> 1.10.3.1087
Date: Thu, 03 Mar 2022 14:06:51 +0000
Message-ID: <162610.c1058075714@nixpkgs.nixlore.dev>
In-Reply-To: <162610@nixpkgs.nixlore.dev>
References: <162610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162610#issuecomment-1058075714
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 162610` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- lumo

  2 packages built:

- clojure
- obb

Lumo seems to be failing on `master` already, at least on darwin (macOS 12.2.1 here).
