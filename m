From: "loco-choco" <loco-choco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] owmods-gui: init at 0.10.0
Date: Sat, 29 Jul 2023 22:42:30 +0000
Message-ID: <246111.c1656941124@nixpkgs.nixlore.dev>
In-Reply-To: <246111@nixpkgs.nixlore.dev>
References: <246111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246111#issuecomment-1656941124
X-GitHub-Login: loco-choco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wanted to make this package be built from source, but it uses pnpm to create tauri's frontend, which is hard to do with the current Node.js build tools.
