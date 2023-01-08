From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qtwebkit: Mark known vulnerable
Date: Sun, 08 Jan 2023 10:23:06 +0000
Message-ID: <201028.c1374791523@nixpkgs.nixlore.dev>
In-Reply-To: <201028@nixpkgs.nixlore.dev>
References: <201028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201028#issuecomment-1374791523
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd say we should have never had a `full`-like. `qtbase` is QtCore and QtWidgets, `qtdeclarative` is, well, QtDeclarative.
