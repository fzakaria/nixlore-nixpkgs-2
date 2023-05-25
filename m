From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] writeScriptBin, writeShellScriptBin: add meta.mainProgram automatically
Date: Thu, 25 May 2023 21:28:15 +0000
Message-ID: <234072.c1563527029@nixpkgs.nixlore.dev>
In-Reply-To: <234072@nixpkgs.nixlore.dev>
References: <234072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234072#issuecomment-1563527029
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't `nix run` already work since it uses `name`? same for [bundlers](https://github.com/NixOS/bundlers/blob/3476034902f2d1dbf3021acd6d883fb39b217697/flake.nix#L27) it seems
