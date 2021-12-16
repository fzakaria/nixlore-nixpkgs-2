From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: move default module location logic to `eval-config.nix`
Date: Thu, 16 Dec 2021 21:44:37 +0000
Message-ID: <126769.c996217265@nixpkgs.nixlore.dev>
In-Reply-To: <126769@nixpkgs.nixlore.dev>
References: <126769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126769#issuecomment-996217265
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quoting @jtojnar on Matrix:

> also `lib` is supposed to be self-contained but `nixosSystem` depends on `nixos/lib`
