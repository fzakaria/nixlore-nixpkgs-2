From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hdf5: 1.10.7 -> 1.12.0
Date: Sun, 11 Apr 2021 15:57:59 +0000
Message-ID: <117584.c817329866@nixpkgs.nixlore.dev>
In-Reply-To: <117584@nixpkgs.nixlore.dev>
References: <117584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117584#issuecomment-817329866
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, this broke lots of stuff.  FreeCAD is another victim: #119156.  It would have been good to run `nixpkgs-review` on this PR.
