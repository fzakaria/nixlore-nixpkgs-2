From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: set SOURCE_DATE_EPOCH to a value python supports
Date: Sun, 14 Jun 2020 08:44:55 +0000
Message-ID: <89794.c643737173@nixpkgs.nixlore.dev>
In-Reply-To: <89794@nixpkgs.nixlore.dev>
References: <89794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89794#issuecomment-643737173
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If Python packaging using Nix needs it, then it needs to propagate the hook. Just make sure you propagate from the right tools.

So should we added it to python's setup hook?
