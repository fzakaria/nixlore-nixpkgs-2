From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Change all packages from "name" to "pname"+"version", remove all uses of meta.version and meta.tag
Date: Tue, 04 Oct 2022 17:39:48 +0000
Message-ID: <103997.c1267340740@nixpkgs.nixlore.dev>
In-Reply-To: <103997@nixpkgs.nixlore.dev>
References: <103997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103997#issuecomment-1267340740
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No because I disagree with that statement.

If you're just fetching data and maybe moving or deleting some files there is no benefit IMO for using in mkDerivation.
