From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scorecard: 2.2.8 -> 3.0.1
Date: Fri, 08 Oct 2021 11:39:27 +0000
Message-ID: <140968.c938573152@nixpkgs.nixlore.dev>
In-Reply-To: <140968@nixpkgs.nixlore.dev>
References: <140968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140968#issuecomment-938573152
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

SOURCE_DATE_EPOCH var that exists isn't right

Might need to use this approach https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/text/chroma/default.nix
