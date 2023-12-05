From: "Cloudef" <Cloudef@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: localstack fails at runtime because of read-only filesystem (nix store)
Date: Tue, 05 Dec 2023 08:26:51 +0000
Message-ID: <245591.c1840249647@nixpkgs.nixlore.dev>
In-Reply-To: <245591@nixpkgs.nixlore.dev>
References: <245591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245591#issuecomment-1840249647
X-GitHub-Login: Cloudef
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It might make sense to package localstack with runtime instead of the light localstack that needs docker.
