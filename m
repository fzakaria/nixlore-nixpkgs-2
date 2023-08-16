From: "Henry-Hiles" <Henry-Hiles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] google-cursor: init at 2.0.0
Date: Wed, 16 Aug 2023 01:52:23 +0000
Message-ID: <249423.c1679851077@nixpkgs.nixlore.dev>
In-Reply-To: <249423@nixpkgs.nixlore.dev>
References: <249423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249423#issuecomment-1679851077
X-GitHub-Login: Henry-Hiles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The derivation code looks pretty good to me. The only improvement I could suggest is building from source rather than fetching prebuilt artefacts, but I'm not sure this matters much for packages that don't contain any executable code.

Yeah, I thought about building it but I thought this was fine, as these are not executables.
