From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] open-music-kontrollers: init
Date: Wed, 09 Mar 2022 18:29:08 +0000
Message-ID: <106822.c1063230756@nixpkgs.nixlore.dev>
In-Reply-To: <106822@nixpkgs.nixlore.dev>
References: <106822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106822#issuecomment-1063230756
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How do you test out the executables tho? The lv2lint usage says this: `lv2lint [OPTIONS] {PLUGIN_URI}*` but I'm not gonna put in a nix store path there am I?

``lv2lint 'http://open-music-kontrollers.ch/lv2/eteroj#cloak'``
