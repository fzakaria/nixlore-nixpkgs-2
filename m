From: "PanAeon" <PanAeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: noisetorch missing capabilities and hence fails to run
Date: Thu, 08 Jun 2023 06:22:20 +0000
Message-ID: <236577.c1581958417@nixpkgs.nixlore.dev>
In-Reply-To: <236577@nixpkgs.nixlore.dev>
References: <236577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236577#issuecomment-1581958417
X-GitHub-Login: PanAeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, do you use it, as a nixos module (e.g. `programs.noisetorch.enable = true`) or as a regular package? I believe necessary capabilities are added when noisetorch is used as a module.
