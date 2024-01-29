From: "koppor" <koppor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pdfstudio: init at 2021.1.1
Date: Mon, 29 Jan 2024 13:17:25 +0000
Message-ID: <151287.c1914678731@nixpkgs.nixlore.dev>
In-Reply-To: <151287@nixpkgs.nixlore.dev>
References: <151287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151287#issuecomment-1914678731
X-GitHub-Login: koppor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the googlers, find all package variants at https://search.nixos.org/packages?channel=unstable&from=0&size=50&sort=relevance&type=packages&query=pdfstudio

    nix-shell -p pdfstudio2023

gives you a shell with pdfstudio, where you can run `pdfstudio2023`.
