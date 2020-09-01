From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add vscode-json-languageserver-bin node package
Date: Tue, 01 Sep 2020 10:49:27 +0000
Message-ID: <95760.c684763842@nixpkgs.nixlore.dev>
In-Reply-To: <95760@nixpkgs.nixlore.dev>
References: <95760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95760#issuecomment-684763842
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Needs a rebase. It'd make sense for this change to be in two commits; one for `node-packages.json` and one for regenerating the package set. The latter isn't just about adding this package, but updates everything iirc.
