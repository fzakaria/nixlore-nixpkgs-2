From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shell_gpt: init at 0.7.3
Date: Tue, 28 Mar 2023 15:30:51 +0000
Message-ID: <222240.c1487125319@nixpkgs.nixlore.dev>
In-Reply-To: <222240@nixpkgs.nixlore.dev>
References: <222240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222240#issuecomment-1487125319
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it's using nix-update under the hood, it should work for any nix package. you can test it by trying nix-update on your package, if it works, then you are good to go.
