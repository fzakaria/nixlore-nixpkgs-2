From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] discord 0.0.26 -> 0.0.27
Date: Tue, 09 May 2023 19:50:48 +0000
Message-ID: <230924.c1540802573@nixpkgs.nixlore.dev>
In-Reply-To: <230924@nixpkgs.nixlore.dev>
References: <230924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230924#issuecomment-1540802573
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please check if the wrapper script reports anything on your side if you run `Discord` from a terminal. If your `~/.config/discord/settings.json` is malformed, you might have to fix it yourself. Using 0.0.26 works fine for me, as long as the settings file is correct.
```
↪ Discord 
[Nix] Disabling updates already done
Discord 0.0.26
Starting app.
```
