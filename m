From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.dash-to-dock v79 -> v80
Date: Mon, 17 Apr 2023 20:26:24 +0000
Message-ID: <226703.c1512037307@nixpkgs.nixlore.dev>
In-Reply-To: <226703@nixpkgs.nixlore.dev>
References: <226703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226703#issuecomment-1512037307
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try actively nulling the hash. This is a fixed-output derivation, so it might be wrong in your cache.
