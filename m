From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] babashka: Add wrapper
Date: Sun, 02 Jul 2023 22:14:56 +0000
Message-ID: <241119.c1616861684@nixpkgs.nixlore.dev>
In-Reply-To: <241119@nixpkgs.nixlore.dev>
References: <241119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241119#issuecomment-1616861684
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We also have `obb`, which depends on babashka, but it's broken, I'm marking it as broken:
https://hydra.nixos.org/job/nixpkgs/trunk/obb.aarch64-darwin/all
