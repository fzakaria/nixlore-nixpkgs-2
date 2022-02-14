From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sony-headphones-client: add updateScript
Date: Mon, 14 Feb 2022 22:11:52 +0000
Message-ID: <160007.c1039622155@nixpkgs.nixlore.dev>
In-Reply-To: <160007@nixpkgs.nixlore.dev>
References: <160007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160007#issuecomment-1039622155
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you have any indication that update script is necessary at all? The github fetcher is well supported by @r-ryantm. And for local use cases their is `nix-update --build --commit sony-headphones-client`.
