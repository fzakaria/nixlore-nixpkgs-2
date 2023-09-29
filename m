From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/v2ray: change the type of `config` field
Date: Fri, 29 Sep 2023 17:18:27 +0000
Message-ID: <163810.c1741244280@nixpkgs.nixlore.dev>
In-Reply-To: <163810@nixpkgs.nixlore.dev>
References: <163810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163810#issuecomment-1741244280
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

JSON seems a bit strange, but I can't see a clear convention on how to deal with this kind of situation, and indeed there is some precedence of using 'json' here (`nixos/modules/services/networking/jicofo.nix`). Any opinion v2ray maintainer @servalcatty ?
