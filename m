From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nuspell: 3.1.2 -> 4.0.0, fix license
Date: Sat, 24 Oct 2020 06:27:58 +0000
Message-ID: <101512.c715784322@nixpkgs.nixlore.dev>
In-Reply-To: <101512@nixpkgs.nixlore.dev>
References: <101512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101512#issuecomment-715784322
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 That's just ruby failing to build, take a look at https://github.com/NixOS/nixpkgs/issues/101330. I'll give this a go with my hacky -Wl,-w workaround for ruby.
