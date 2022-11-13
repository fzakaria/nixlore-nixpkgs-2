From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] terraform-providers.gitlab: 3.18.0 -> 3.19.0
Date: Sun, 13 Nov 2022 11:38:56 +0000
Message-ID: <200642.c1312709055@nixpkgs.nixlore.dev>
In-Reply-To: <200642@nixpkgs.nixlore.dev>
References: <200642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200642#issuecomment-1312709055
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok sorted. The crash was not related to the upgrade and also happened with the current version due to a change in gitlab.
https://github.com/NixOS/nixpkgs/commit/f4c035eaccee30d9bec92c12eb68feb3c7dbc2d7 is good to go.
