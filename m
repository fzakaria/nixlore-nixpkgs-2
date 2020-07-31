From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.gast_0_2_2: init for tensorflow
Date: Fri, 31 Jul 2020 06:24:10 +0000
Message-ID: <89496.c666952151@nixpkgs.nixlore.dev>
In-Reply-To: <89496@nixpkgs.nixlore.dev>
References: <89496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89496#issuecomment-666952151
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Simply put, the older tensorflow will no longer work with Nixpkgs, unless the user themselves performs an override to fix it, thereby breaking other packages in the package set.
