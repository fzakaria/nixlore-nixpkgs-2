From: "lorenzleutgeb" <lorenzleutgeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdftk: 3.3.1 -> 3.3.2
Date: Wed, 22 Dec 2021 17:45:00 +0000
Message-ID: <151791.c999756402@nixpkgs.nixlore.dev>
In-Reply-To: <151791@nixpkgs.nixlore.dev>
References: <151791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151791#issuecomment-999756402
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Wrong hash?

Yes. Overlooked the fixed-output derivation for dependencies. Should be fine now. Sorry.
