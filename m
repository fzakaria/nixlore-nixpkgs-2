From: "hawkw" <hawkw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: logiops
Date: Thu, 13 May 2021 16:21:33 +0000
Message-ID: <122208.c840671986@nixpkgs.nixlore.dev>
In-Reply-To: <122208@nixpkgs.nixlore.dev>
References: <122208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122208#issuecomment-840671986
X-GitHub-Login: hawkw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (e.g. right now all of the config for the `logiops` service I created is all just one big `extraConfig` string).

FWIW, I started on defining the config in Nix, rather than a big string --- I could probably get it working fairly soon and we could add that to your change.
