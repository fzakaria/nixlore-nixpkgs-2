From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rename nix attribute dfeet to d-feet (the actual program name)
Date: Mon, 18 Apr 2022 23:44:33 +0000
Message-ID: <169210.c1101860085@nixpkgs.nixlore.dev>
In-Reply-To: <169210@nixpkgs.nixlore.dev>
References: <169210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169210#issuecomment-1101860085
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can set meta.mainProgram to the binary name so that it would be used with nix run.
