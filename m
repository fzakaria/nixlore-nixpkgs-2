From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: don't use lib.optional with a list
Date: Thu, 22 Jun 2023 23:39:52 +0000
Message-ID: <239262.c1603440340@nixpkgs.nixlore.dev>
In-Reply-To: <239262@nixpkgs.nixlore.dev>
References: <239262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239262#issuecomment-1603440340
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`firefox/common.nix` is actually `buildMozillaMach`. Otherwise this looks good to me.
