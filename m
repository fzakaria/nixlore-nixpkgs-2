From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python39: 3.9.10 -> 3.9.11; python310: 3.10.2 -> 3.10.3
Date: Wed, 16 Mar 2022 22:51:43 +0000
Message-ID: <164473.c1069719542@nixpkgs.nixlore.dev>
In-Reply-To: <164473@nixpkgs.nixlore.dev>
References: <164473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164473#issuecomment-1069719542
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The security content here are the `urllib.request` and `importlib.metadata` issues I take it. Because I would hope we use unbundled libs for all the others.
