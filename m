From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-spellcheck: fix build on darwin
Date: Fri, 05 Nov 2021 23:22:15 +0000
Message-ID: <144692.c962275476@nixpkgs.nixlore.dev>
In-Reply-To: <144692@nixpkgs.nixlore.dev>
References: <144692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144692#issuecomment-962275476
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Considering that many people builds the package succesfully on `x86_64-darwin`, I assume that something is wrong with @siraben system (sandbox enabled, corrupted `/nix/store`, faulty hardware, etc).

I will go and merge it them.
