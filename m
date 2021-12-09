From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Update liquidsoap to 2.0.5
Date: Thu, 09 Dec 2021 20:13:40 +0000
Message-ID: <140777.c990210406@nixpkgs.nixlore.dev>
In-Reply-To: <140777@nixpkgs.nixlore.dev>
References: <140777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140777#issuecomment-990210406
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1 package failed to build:
ligo

6 packages built:
libbap liquidsoap python38Packages.bap python39Packages.bap reason shine

but then when I tried building ligo manually it worked so it was just flaky with nix-review for some weird reason
