From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages.mkDerivation: propagate pc deps for GHC >= 9.4
Date: Sat, 29 Jul 2023 13:33:19 +0000
Message-ID: <245611.c1656732157@nixpkgs.nixlore.dev>
In-Reply-To: <245611@nixpkgs.nixlore.dev>
References: <245611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245611#issuecomment-1656732157
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Code now correctly deals with `null` in the input list.
