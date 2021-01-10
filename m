From: "eliasp" <eliasp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kmail: fix calling ext. applications
Date: Sun, 10 Jan 2021 19:46:04 +0000
Message-ID: <108824.c757532555@nixpkgs.nixlore.dev>
In-Reply-To: <108824@nixpkgs.nixlore.dev>
References: <108824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108824#issuecomment-757532555
X-GitHub-Login: eliasp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Split it up now into 2 separate commits, so the actual change becomes more clear and is not obscured by the move of `kmail.nix` → `kmail/default.nix` in 57f182c.
