From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CheckMeta does not work
Date: Tue, 13 Sep 2022 22:37:42 +0000
Message-ID: <191124.c1246017200@nixpkgs.nixlore.dev>
In-Reply-To: <191124@nixpkgs.nixlore.dev>
References: <191124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191124#issuecomment-1246017200
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That issue is 😱, but I'm not sure this is the one I'm running into since even blatant errors like setting `description = true;` do not fail my evaluation. It really looks like the check is not running at all, but I also can't get it to work somehow.
