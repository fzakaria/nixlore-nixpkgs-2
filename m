From: "shyim" <shyim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opensearch-cli cannot find java "in bundled sdk"
Date: Sat, 10 Jun 2023 16:08:28 +0000
Message-ID: <237057.c1585716642@nixpkgs.nixlore.dev>
In-Reply-To: <237057@nixpkgs.nixlore.dev>
References: <237057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237057#issuecomment-1585716642
X-GitHub-Login: shyim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

wrapping is missing for `opensearch-cli` https://github.com/NixOS/nixpkgs/blob/21951114383770f96ae528d0ae68824557768e81/pkgs/servers/search/opensearch/default.nix#L41

I will take a look :)
