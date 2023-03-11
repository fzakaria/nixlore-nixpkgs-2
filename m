From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sqlalchemy_1: bring back 1.x for .databases
Date: Sat, 11 Mar 2023 16:33:18 +0000
Message-ID: <220680.c1464947979@nixpkgs.nixlore.dev>
In-Reply-To: <220680@nixpkgs.nixlore.dev>
References: <220680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220680#issuecomment-1464947979
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think this is about ansible really.  It's databases that's incompatible with sqlalchemy update.  And fastapi (and others) depend on databases.
