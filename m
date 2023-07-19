From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/boot/stage-1: chase symlinks when copying binaries
Date: Wed, 19 Jul 2023 12:55:00 +0000
Message-ID: <244177.c1642032897@nixpkgs.nixlore.dev>
In-Reply-To: <244177@nixpkgs.nixlore.dev>
References: <244177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244177#issuecomment-1642032897
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to have broken `nixosTests.simple` and all of the other nixosTests.
