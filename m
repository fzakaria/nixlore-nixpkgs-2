From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/switch-to-configuration: Make drop-ins less strict
Date: Mon, 27 Dec 2021 10:10:48 +0000
Message-ID: <150897.c1001488457@nixpkgs.nixlore.dev>
In-Reply-To: <150897@nixpkgs.nixlore.dev>
References: <150897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150897#issuecomment-1001488457
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note there's also [`pystemd`](https://github.com/facebookincubator/pystemd), which can be used to get information about unit files in a programmatic fashion. I'm not sure if it can be configured to use the to-be-switched-to unit path, though.
