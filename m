From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ion: fix build on darwin
Date: Mon, 30 Nov 2020 20:20:46 +0000
Message-ID: <105395.c736020146@nixpkgs.nixlore.dev>
In-Reply-To: <105395@nixpkgs.nixlore.dev>
References: <105395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105395#issuecomment-736020146
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, you're right, but this doesn't show up in `nix-build`, only `nixpkgs-review`. Is the latter doing some extra sandboxing or something?
