From: "bhootd" <bhootd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ocaml-vdom: init at 0.2
Date: Sun, 21 Aug 2022 19:38:02 +0000
Message-ID: <187622.c1221608122@nixpkgs.nixlore.dev>
In-Reply-To: <187622@nixpkgs.nixlore.dev>
References: <187622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187622#issuecomment-1221608122
X-GitHub-Login: bhootd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems that `ojs` should be listed in `propagatedBuildInputs`.

I am using this derivation successfully in this flake: https://github.com/jayesh-bhoot/pin-unpin-tab/blob/ocaml-vdom/flake.nix

To me, same logic as I described in https://github.com/NixOS/nixpkgs/pull/172194#discussion_r950890355 should apply here too.
