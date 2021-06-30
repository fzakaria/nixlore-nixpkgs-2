From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.backports-entry-points-selectable: 1.0.4 -> 1.1.0
Date: Wed, 30 Jun 2021 18:05:25 +0000
Message-ID: <128762.c871618625@nixpkgs.nixlore.dev>
In-Reply-To: <128762@nixpkgs.nixlore.dev>
References: <128762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128762#issuecomment-871618625
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

actually, this is only used in `pytest-randomly` and it's getting removed in https://github.com/NixOS/nixpkgs/pull/123573. could we also just remove the package as a whole in https://github.com/NixOS/nixpkgs/pull/123573?
