From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] config.allowAliases: Define as option
Date: Mon, 04 Apr 2022 18:03:20 +0000
Message-ID: <166792.c1087854456@nixpkgs.nixlore.dev>
In-Reply-To: <166792@nixpkgs.nixlore.dev>
References: <166792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166792#issuecomment-1087854456
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should do this for all config options used in nixpkgs. And then generate documentation out of it like we do with the nixos modules.

See also https://github.com/NixOS/nixpkgs/pull/56227 which takes it even further (though maybe a bit too far with use flags).
