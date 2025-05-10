From: "leo60228" <leo60228@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: JetBrains applications/products installed using JetBrains Toolbox won't start
Date: Sat, 10 May 2025 14:16:26 +0000
Message-ID: <240444.c2868903368@nixpkgs.nixlore.dev>
In-Reply-To: <240444@nixpkgs.nixlore.dev>
References: <240444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240444#issuecomment-2868903368
X-GitHub-Login: leo60228
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another workaround is to use a command like `APPIMAGE_DEBUG_EXEC=$HOME/.local/share/JetBrains/Toolbox/apps/clion/bin/clion jetbrains-toolbox`.
