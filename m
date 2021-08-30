From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ddcutil gnome extension hard codes ddcutil path
Date: Mon, 30 Aug 2021 08:07:48 +0000
Message-ID: <136111.c908136044@nixpkgs.nixlore.dev>
In-Reply-To: <136111@nixpkgs.nixlore.dev>
References: <136111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136111#issuecomment-908136044
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can this be fixed upstream? We could ask them to use `/usr/bin/env`, but that would require the package in the system environment, wouldn't it?
