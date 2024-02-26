From: "abmantis" <abmantis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [AMDGPU/Mesa] Wrong primary adapter with dual GPU setup?
Date: Mon, 26 Feb 2024 12:59:37 +0000
Message-ID: <228586.c1964091523@nixpkgs.nixlore.dev>
In-Reply-To: <228586@nixpkgs.nixlore.dev>
References: <228586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228586#issuecomment-1964091523
X-GitHub-Login: abmantis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Any movement on this one? Or is someone able to provide a more comprehensive example in their dots (I don't want to bloat this thread with support questions)? Unfortunately I have just jumped onto nix and am seemingly suffering from this bug so I have nothing to rollback to :(

If you use all packages from 23.11 (including hyprland) you should have no issues. If you use hyprland's flake, see my comment above on the overlays you need.
