From: "MathiasSven" <MathiasSven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] bambu-studio: init at 01.06.02.04
Date: Wed, 06 Sep 2023 13:38:09 +0000
Message-ID: <206495.c1708390024@nixpkgs.nixlore.dev>
In-Reply-To: <206495@nixpkgs.nixlore.dev>
References: <206495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206495#issuecomment-1708390024
X-GitHub-Login: MathiasSven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there any way I can help move this along without super extensive knowledge of nix? If I can test some stuff for you guys or sth pls let me know. I'm dying to have this in the upstream nixpkgs

The main holdover right now is the upstream's version of OpenSSL being EOL. It seems that it will be soon addressed though. https://github.com/bambulab/BambuStudio/issues/1843#issuecomment-1678483485
