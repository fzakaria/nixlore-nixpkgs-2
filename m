From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.pylint: 2.14.5 -> 2.15.5
Date: Wed, 16 Nov 2022 08:34:13 +0000
Message-ID: <201080.c1316597577@nixpkgs.nixlore.dev>
In-Reply-To: <201080@nixpkgs.nixlore.dev>
References: <201080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201080#issuecomment-1316597577
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The astroid change is necessary for Python 3.11 and is needed by https://github.com/NixOS/nixpkgs/issues/198533.
