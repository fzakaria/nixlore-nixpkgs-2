From: "peterromfeldhk" <peterromfeldhk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azurePkgs: ensure azure namespace is specified
Date: Tue, 05 Apr 2022 05:59:40 +0000
Message-ID: <167248.c1088299529@nixpkgs.nixlore.dev>
In-Reply-To: <167248@nixpkgs.nixlore.dev>
References: <167248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167248#issuecomment-1088299529
X-GitHub-Login: peterromfeldhk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer  maybe worth to add `"azure.keyvault.keys"` to `pythonImportsCheck` in `azure-cli/default.nix`
