From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] der-ascii: init at unstable-2022-01-18
Date: Tue, 07 Feb 2023 22:06:40 +0000
Message-ID: <215137.c1421524368@nixpkgs.nixlore.dev>
In-Reply-To: <215137@nixpkgs.nixlore.dev>
References: <215137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215137#issuecomment-1421524368
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it also [fails](https://logs.nix.ci/?key=nixos/nixpkgs.215137&attempt_id=e1e6daa7-fb3e-473c-a9f6-cb46a276198d) because of a non-existent `vendor/`.
