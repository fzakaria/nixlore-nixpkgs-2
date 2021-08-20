From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: ensure pre/post phase hooks are strings
Date: Fri, 20 Aug 2021 21:57:19 +0000
Message-ID: <134578.c902978159@nixpkgs.nixlore.dev>
In-Reply-To: <134578@nixpkgs.nixlore.dev>
References: <134578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134578#issuecomment-902978159
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can rebase master if you want. I though that it should target staging due to the big number of modified derivations.

We still only rebuild under 10 packages which means we can target master.
