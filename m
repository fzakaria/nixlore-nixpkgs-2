From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hedgedoc: 1.9.0 -> 1.9.4
Date: Sat, 23 Jul 2022 23:24:35 +0000
Message-ID: <178129.c1193204590@nixpkgs.nixlore.dev>
In-Reply-To: <178129@nixpkgs.nixlore.dev>
References: <178129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178129#issuecomment-1193204590
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Our hedgedoc includes this file which upstream does not and has a js error in it. Something with our vendoring is wrong.

``webpack:///node_modules/js-yaml/dist/js-yaml-exposed.mjs``
