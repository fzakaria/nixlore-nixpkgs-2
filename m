From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Bug_compiling_using_Agda_when_Unicode_=E2=9F=A8=E2=9F=A9_is?= =?utf-8?q?_in_file_system?=
Date: Thu, 12 May 2022 22:41:12 +0000
Message-ID: <172752.c1125482820@nixpkgs.nixlore.dev>
In-Reply-To: <172752@nixpkgs.nixlore.dev>
References: <172752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172752#issuecomment-1125482820
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Out of interest, we already have this flag set for the cubical derivation https://github.com/NixOS/nixpkgs/blob/73feaeda91a9e961b9fb65d6945210e241aaf846/pkgs/development/libraries/agda/cubical/default.nix#L14 
Perhaps it should be default for agda, would there be any downside to this?
