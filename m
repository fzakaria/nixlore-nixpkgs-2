From: "OmnipotentEntity" <OmnipotentEntity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] katago: Corrected git commit hash
Date: Wed, 07 Jul 2021 21:14:12 +0000
Message-ID: <129555.c875937579@nixpkgs.nixlore.dev>
In-Reply-To: <129555@nixpkgs.nixlore.dev>
References: <129555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129555#issuecomment-875937579
X-GitHub-Login: OmnipotentEntity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only thing this will affect are people who:

1. Use NixOS or Nix
2. Use katago
3. Contribute to [distributed training](https://katagotraining.org/) with their Nix built copy of katago.
4. Want to upgrade from v1.8.2 to v1.9.1

I'm pretty certain that Venn diagram is just me.  But it would be nice if v1.9.1 made it to the unstable channel already, that this is backported.  I don't think any releases are affected?
