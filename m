From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.findlib: detect conflicts of version early
Date: Wed, 01 Feb 2023 21:00:24 +0000
Message-ID: <205646.c1412713324@nixpkgs.nixlore.dev>
In-Reply-To: <205646@nixpkgs.nixlore.dev>
References: <205646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205646#issuecomment-1412713324
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good to know there is a quick workaround. I hope we can come up with a proper fix (e.g., drop `findlib` from the build inputs).
