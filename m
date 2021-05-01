From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-language-server: disable when python>=3.9
Date: Sat, 01 May 2021 16:29:31 +0000
Message-ID: <121382.c830658054@nixpkgs.nixlore.dev>
In-Reply-To: <121382@nixpkgs.nixlore.dev>
References: <121382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121382#issuecomment-830658054
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Except `python39Packages.parso` builds just fine.

But python-language-server is, according to the aforementioned issue, not compatible with parso 0.8.
