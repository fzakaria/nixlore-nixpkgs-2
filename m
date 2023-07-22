From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncthing: Use API to merge / override configurations
Date: Sat, 22 Jul 2023 21:20:58 +0000
Message-ID: <230196.c1646673782@nixpkgs.nixlore.dev>
In-Reply-To: <230196@nixpkgs.nixlore.dev>
References: <230196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230196#issuecomment-1646673782
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm a bit unhappy that we are no longer atomic if we do multiple curl requests
