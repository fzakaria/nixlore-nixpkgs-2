From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Fix string escaping
Date: Tue, 02 Mar 2021 15:20:41 +0000
Message-ID: <114853.c788986239@nixpkgs.nixlore.dev>
In-Reply-To: <114853@nixpkgs.nixlore.dev>
References: <114853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114853#issuecomment-788986239
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Making changes to `poetry2nix` in nixpkgs is pretty useless as it's developed outside at https://github.com/nix-community/poetry2nix.
These _WILL_ be overwritten when `poetry2nix` is updated.
