From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "gettext: 0.21 -> 0.21.1"
Date: Thu, 01 Jun 2023 16:36:07 +0000
Message-ID: <235398.c1572378873@nixpkgs.nixlore.dev>
In-Reply-To: <235398@nixpkgs.nixlore.dev>
References: <235398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235398#issuecomment-1572378873
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll check if fetching directly from `https://ftp.gnu.org/pub/gnu/gettext/${pname}-${version}.tar.gz` helps. It's likely that some GNU mirrors are faulty.

EDIT: opened #235421.
