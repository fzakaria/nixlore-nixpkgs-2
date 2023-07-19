From: "PassiveLemon" <PassiveLemon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: GDLauncher
Date: Wed, 19 Jul 2023 13:18:21 +0000
Message-ID: <151244.c1642067831@nixpkgs.nixlore.dev>
In-Reply-To: <151244@nixpkgs.nixlore.dev>
References: <151244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151244#issuecomment-1642067831
X-GitHub-Login: PassiveLemon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've got an almost working derivation for this: https://github.com/NixOS/nixpkgs/pull/244249
The dependencies currently cause a lot of issues which need hacky workarounds. Except, all these do it cause it to not error when building, and doesn't actually build GDL. If anyone has suggestions for it, please, do let me know.
