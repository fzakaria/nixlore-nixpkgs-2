From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: prismlauncher
Date: Mon, 01 May 2023 20:35:01 +0000
Message-ID: <229358.c1530204822@nixpkgs.nixlore.dev>
In-Reply-To: <229358@nixpkgs.nixlore.dev>
References: <229358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229358#issuecomment-1530204822
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you try building it manually against the latest nixpkgs-unstable revision using `nix build nixpkgs#prismlauncher`?
