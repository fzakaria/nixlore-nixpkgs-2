From: "cigrainger" <cigrainger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zenbones.nvim
Date: Sat, 06 Aug 2022 07:16:38 +0000
Message-ID: <185380.c1207165089@nixpkgs.nixlore.dev>
In-Reply-To: <185380@nixpkgs.nixlore.dev>
References: <185380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185380#issuecomment-1207165089
X-GitHub-Login: cigrainger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay appears I just needed to add `buildInputs = [ pkgs.neovim ];`. 🤦  I'll open a PR.
