From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos installer tests fail
Date: Wed, 26 Aug 2020 15:30:11 +0000
Message-ID: <96361.c680953171@nixpkgs.nixlore.dev>
In-Reply-To: <96361@nixpkgs.nixlore.dev>
References: <96361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96361#issuecomment-680953171
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/Emantor/nixpkgs/commit/901de1173247b916f3575eb5ce1af5c417eda381.
Suppose the issue started already in 820a197b5fee32f946f7cfba2010ce28c8d07a4f.

Not being able to fetch patches because an installer test depends on it is not very convenient.
