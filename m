From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-option does not support flakes
Date: Sat, 12 Sep 2020 18:42:24 +0000
Message-ID: <97855.c691529299@nixpkgs.nixlore.dev>
In-Reply-To: <97855@nixpkgs.nixlore.dev>
References: <97855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97855#issuecomment-691529299
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I'm aware of that. The core problem is IMHO that `nixos-option` doesn't even compile with `nixUnstable` (IIRC).
