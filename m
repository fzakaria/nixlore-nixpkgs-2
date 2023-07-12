From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] peering-manager: init
Date: Wed, 12 Jul 2023 15:27:19 +0000
Message-ID: <202159.r1526641891@nixpkgs.nixlore.dev>
In-Reply-To: <202159@nixpkgs.nixlore.dev>
References: <202159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202159#pullrequestreview-1526641891
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`packageOverrides` is exactly the way to go here :)

But `meta` is missing completely.
