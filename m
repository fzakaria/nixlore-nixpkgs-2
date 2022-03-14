From: "vs49688" <vs49688@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openrussian-cli package cannot find necessary Lua modules
Date: Mon, 14 Mar 2022 15:02:02 +0000
Message-ID: <164118.c1066909947@nixpkgs.nixlore.dev>
In-Reply-To: <164118@nixpkgs.nixlore.dev>
References: <164118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/164118#issuecomment-1066909947
X-GitHub-Login: vs49688
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is caused by https://github.com/NixOS/nixpkgs/issues/161375 and a fix is currently in staging-next. See https://github.com/NixOS/nixpkgs/pull/161396.
