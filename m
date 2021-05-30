From: "jmc-figueira" <jmc-figueira@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix neovim.override
Date: Sun, 30 May 2021 20:13:32 +0000
Message-ID: <124785.c851055073@nixpkgs.nixlore.dev>
In-Reply-To: <124785@nixpkgs.nixlore.dev>
References: <124785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124785#issuecomment-851055073
X-GitHub-Login: jmc-figueira
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry to bother again, but, while I was able to successfully load my configuration again by using an override (with the package from master), I wasn't able to do so through the module (by setting `package = master-pkgs.neovim-unwrapped`). It is a minor issue, all things considered, but I thought I'd better report it anyhow.
