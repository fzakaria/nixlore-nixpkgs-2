From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/mandoc: init; nixos/documentation: refactor
Date: Sun, 02 Jan 2022 19:49:40 +0000
Message-ID: <139333.c1003765899@nixpkgs.nixlore.dev>
In-Reply-To: <139333@nixpkgs.nixlore.dev>
References: <139333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139333#issuecomment-1003765899
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`mandoc.manPath` should probably accept absolute paths too, for man pages outside of `/run/current-system/sw`.
