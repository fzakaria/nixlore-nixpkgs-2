From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kanidm: init at 1.1.0-alpha.8, add module
Date: Sun, 28 Nov 2021 15:09:58 +0000
Message-ID: <143134.c981101571@nixpkgs.nixlore.dev>
In-Reply-To: <143134@nixpkgs.nixlore.dev>
References: <143134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143134#issuecomment-981101571
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, it’s nice too see a pull-request for kanidm. I’m using it for quite a while but never got it clean enough to submit it.
I’m using the PAM integration and – since last week – also the oidc support to connect it to matrix-synapse and hedgedoc.
Maybe you can take some inspiration from the module: https://github.com/Flakebi/nixpkgs/commit/085df2dbebad0f3ceff470f28c30f116ea4a5e10
