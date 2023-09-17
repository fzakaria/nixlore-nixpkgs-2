From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fireqos: add state directory
Date: Sun, 17 Sep 2023 01:35:43 +0000
Message-ID: <246417.r1630028913@nixpkgs.nixlore.dev>
In-Reply-To: <246417@nixpkgs.nixlore.dev>
References: <246417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246417#pullrequestreview-1630028913
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why a `tmpfiles` rule rather than adding `RuntimeDirectory` or `StateDirectory` to the service definition?
