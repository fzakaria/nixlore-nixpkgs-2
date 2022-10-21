From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libreoffice: fix *.desktop files Exec commands
Date: Fri, 21 Oct 2022 09:15:49 +0000
Message-ID: <196994.c1286687280@nixpkgs.nixlore.dev>
In-Reply-To: <196994@nixpkgs.nixlore.dev>
References: <196994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196994#issuecomment-1286687280
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should it `default.nix` or in the wrapper?

I would suggest leaving it `default.nix` as it belongs to the package itself (and not necessarily the wrapper)
