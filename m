From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electron_21: init at 21.0.1
Date: Mon, 03 Oct 2022 22:40:28 +0000
Message-ID: <194289.c1266147014@nixpkgs.nixlore.dev>
In-Reply-To: <194289@nixpkgs.nixlore.dev>
References: <194289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194289#issuecomment-1266147014
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You also need to add `electron_21` on line 15902 of `pkgs/top-level/all-packages.nix` (right after `electron_20`);
