From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minimal-bootstrap.musl: init at 1.2.4
Date: Wed, 13 Sep 2023 07:01:17 +0000
Message-ID: <254888.c1717058671@nixpkgs.nixlore.dev>
In-Reply-To: <254888@nixpkgs.nixlore.dev>
References: <254888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254888#issuecomment-1717058671
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that if at the end we end up with bootstrap tools that can be plugged in to the existing stdenv bootstrap with minimal changes, then musl should be ok. (I think that's the goal of this project)
