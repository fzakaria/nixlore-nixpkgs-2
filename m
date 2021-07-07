From: "slightknack" <slightknack@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging Request: Buttercup Password Manager
Date: Wed, 07 Jul 2021 10:19:11 +0000
Message-ID: <129523.c875482465@nixpkgs.nixlore.dev>
In-Reply-To: <129523@nixpkgs.nixlore.dev>
References: <129523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129523#issuecomment-875482465
X-GitHub-Login: slightknack
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: got it to run with `appimage-run` by overriding `extraPkgs` to include `libsecret`.
