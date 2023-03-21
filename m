From: "mikroskeem" <mikroskeem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker: add pointer to related nix option
Date: Tue, 21 Mar 2023 20:47:40 +0000
Message-ID: <222405.c1478559063@nixpkgs.nixlore.dev>
In-Reply-To: <222405@nixpkgs.nixlore.dev>
References: <222405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222405#issuecomment-1478559063
X-GitHub-Login: mikroskeem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that this pointer doesn't fit into derivation's description, because NixOS modules and packages are separate. I haven't seen this in any other derivations either, it would feel bit out of place compared to others.
