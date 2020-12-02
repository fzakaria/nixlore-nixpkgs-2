From: "rb2k" <rb2k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] idevicerestore: Add darwin build support.
Date: Wed, 02 Dec 2020 19:52:37 +0000
Message-ID: <105722.c737458263@nixpkgs.nixlore.dev>
In-Reply-To: <105722@nixpkgs.nixlore.dev>
References: <105722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105722#issuecomment-737458263
X-GitHub-Login: rb2k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000  thanks for the quick review!
I just noticed that I needed to whitelist a few libraries as well so I don't need the env var.
I'll incorporate your changes and I'll try to do some reading if that has to go into a separate PR.
