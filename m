From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] @electron-forge/cli: init at 6.0.0-beta.54
Date: Sat, 06 Mar 2021 18:02:12 +0000
Message-ID: <115230.c792001039@nixpkgs.nixlore.dev>
In-Reply-To: <115230@nixpkgs.nixlore.dev>
References: <115230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115230#issuecomment-792001039
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The above error is strange, why would electron-forge end up creating files that are read-only? Is this due to being put inside the `/nix/store`?

Does it copy files from the nix store?
