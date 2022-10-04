From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ipaexfont: use mkDerivation
Date: Tue, 04 Oct 2022 13:50:45 +0000
Message-ID: <193933.c1267033855@nixpkgs.nixlore.dev>
In-Reply-To: <193933@nixpkgs.nixlore.dev>
References: <193933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193933#issuecomment-1267033855
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We don't need or want to layer fonts into two fixed output derivations.
