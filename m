From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/manual/writing-nixos-tests: document how to disable Black silently
Date: Thu, 11 Mar 2021 15:18:13 +0000
Message-ID: <115879.c796812060@nixpkgs.nixlore.dev>
In-Reply-To: <115879@nixpkgs.nixlore.dev>
References: <115879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115879#issuecomment-796812060
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's https://github.com/NixOS/nixpkgs/issues/72964, which proposes switching to less stricter linting, so these kind of interpolations are not too much of a problem, but we shouldn't encourage disabling linting alltogether.
