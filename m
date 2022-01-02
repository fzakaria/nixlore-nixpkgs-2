From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] comma: init at 1.1.0
Date: Sun, 02 Jan 2022 16:53:26 +0000
Message-ID: <150431.c1003744523@nixpkgs.nixlore.dev>
In-Reply-To: <150431@nixpkgs.nixlore.dev>
References: <150431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150431#issuecomment-1003744523
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Dependency `nix-index` doesn't build on `aarch64-darwin`, any @NixOS/darwin-maintainers aware of this?

nix-index hasn't had a stable release since 2018 - this PR https://github.com/NixOS/nixpkgs/pull/153229 updates nix-index to unstable to support aarch64-darwin build
