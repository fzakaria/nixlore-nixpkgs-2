From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coq_8_14: init at 8.14+rc1
Date: Mon, 27 Sep 2021 19:12:55 +0000
Message-ID: <138274.c928192821@nixpkgs.nixlore.dev>
In-Reply-To: <138274@nixpkgs.nixlore.dev>
References: <138274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138274#issuecomment-928192821
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vbgl I can blindly apply this suggested `installPhase` for the Coq package, but how do I test that things are fine (and that things aren't already fine with the current version)? All I have been testing so far is whether Coq packages build fine using the Coq Nix Toolbox CI and there have been no issue of that sort.
