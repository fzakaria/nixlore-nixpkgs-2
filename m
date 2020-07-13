From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud: allow hosting with apache httpd webserver
Date: Mon, 13 Jul 2020 22:42:15 +0000
Message-ID: <93070.c657832594@nixpkgs.nixlore.dev>
In-Reply-To: <93070@nixpkgs.nixlore.dev>
References: <93070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93070#issuecomment-657832594
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dasj19 do you actually run `httpd` on NixOS?
@Ma27 FYI the `httpd` module has support for most things the `nginx` module supports, including ACME. Despite this I completely agree with you that we shouldn't do this, though :smile:
