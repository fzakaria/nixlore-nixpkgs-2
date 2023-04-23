From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CS:GO on steam fails to join game: "VAC was unable to verify your game session"
Date: Sun, 23 Apr 2023 15:37:26 +0000
Message-ID: <227791.c1519094943@nixpkgs.nixlore.dev>
In-Reply-To: <227791@nixpkgs.nixlore.dev>
References: <227791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227791#issuecomment-1519094943
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me in the past, I would do:

- See if there was any errors in console (sometimes things fail to load)
- Verify integrity of game
- Restart steam
- Restart computer
- Look for an open ticket on https://github.com/ValveSoftware/csgo-osx-linux
