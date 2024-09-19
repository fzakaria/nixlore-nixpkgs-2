From: "RafaelKr" <RafaelKr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RFC42 tracking issue
Date: Thu, 19 Sep 2024 14:18:28 +0000
Message-ID: <144575.c2361123891@nixpkgs.nixlore.dev>
In-Reply-To: <144575@nixpkgs.nixlore.dev>
References: <144575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144575#issuecomment-2361123891
X-GitHub-Login: RafaelKr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd like to mention that PHP (not the phpfpm module) also uses extraConfig. There it also would make sense to migrate to RFC42.
See https://github.com/NixOS/nixpkgs/blob/a9478ce4d0378dce2f672bae392fb67afaae4158/pkgs/development/interpreters/php/generic.nix
