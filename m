From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] agda: fix build on aarch64-darwin
Date: Sun, 22 Jan 2023 00:06:12 +0000
Message-ID: <211968.c1399361571@nixpkgs.nixlore.dev>
In-Reply-To: <211968@nixpkgs.nixlore.dev>
References: <211968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211968#issuecomment-1399361571
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should go in `configuration-darwin.nix` in the appropriate aarch64-darwin section. (Or is there an overlay chaining issue?)
