From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.routes: init at 0.9.1
Date: Wed, 30 Jun 2021 02:59:03 +0000
Message-ID: <128600.r695654725@nixpkgs.nixlore.dev>
In-Reply-To: <128600@nixpkgs.nixlore.dev>
References: <128600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128600#pullrequestreview-695654725
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please set `useDune2 = true;` and `minimalOCamlVersion = "4.05";`.

Also, the two commits appear to be in the wrong order.
