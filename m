From: "clerie" <clerie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.ywsd: init at 0.13.1
Date: Fri, 15 Sep 2023 14:21:13 +0000
Message-ID: <255142.c1721364455@nixpkgs.nixlore.dev>
In-Reply-To: <255142@nixpkgs.nixlore.dev>
References: <255142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255142#issuecomment-1721364455
X-GitHub-Login: clerie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream package requires an old sqlalchemy version that is not supported in nixpkgs anymore. We can try adding it again as soon as upstream updates their dependencies.
