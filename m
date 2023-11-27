From: "MDM23" <MDM23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Surrealist
Date: Mon, 27 Nov 2023 16:09:48 +0000
Message-ID: <255193.c1828145852@nixpkgs.nixlore.dev>
In-Reply-To: <255193@nixpkgs.nixlore.dev>
References: <255193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255193#issuecomment-1828145852
X-GitHub-Login: MDM23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I could provide a working derivation with a precompiled Linux binary from the official deb-package. Building from source would be a bit more difficult as the upstream repo uses pnpm for the frontend and it does not have a regular `package-lock.json` file.
