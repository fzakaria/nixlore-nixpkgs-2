From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/portunus: use openldap compiled with libxcrypt-legacy
Date: Wed, 17 May 2023 14:30:50 +0000
Message-ID: <231502.c1551512327@nixpkgs.nixlore.dev>
In-Reply-To: <231502@nixpkgs.nixlore.dev>
References: <231502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231502#issuecomment-1551512327
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was closed because @majewsky did not consider it worth while a year ago. I talked to him about this a few weeks ago and he didn't have any concrete plans to change this in the near future. Given the state of the current program being that it just crash loops without a proper error message on existing and new installations this must go in 23.05 regardless of what upstream decides.
