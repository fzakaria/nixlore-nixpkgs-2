From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pynetdicom: init at 1.5.5
Date: Mon, 08 Feb 2021 02:51:47 +0000
Message-ID: <109448.c774831553@nixpkgs.nixlore.dev>
In-Reply-To: <109448@nixpkgs.nixlore.dev>
References: <109448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109448#issuecomment-774831553
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably needs `__darwinAlllowLocalNetworking = true;`.
