From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] armitage: init at unstable-2022-12-05
Date: Tue, 23 Aug 2022 16:34:27 +0000
Message-ID: <185044.c1224318215@nixpkgs.nixlore.dev>
In-Reply-To: <185044@nixpkgs.nixlore.dev>
References: <185044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185044#issuecomment-1224318215
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The default.nix looks a bit complicated, could we split this up into `pkgs/tools/security/armitage/default.nix` and `pkgs/tools/security/armitage/teamserver.nix`?
