From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.ptyprocess: fix stuck tests on darwin
Date: Sat, 10 Apr 2021 14:08:56 +0000
Message-ID: <118948.c817142464@nixpkgs.nixlore.dev>
In-Reply-To: <118948@nixpkgs.nixlore.dev>
References: <118948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118948#issuecomment-817142464
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not sure why ofborg doesn't check darwin.

Because it has no or to little darwin builders and if everything is done except darwin it is ignored.
