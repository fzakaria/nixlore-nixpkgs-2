From: "Luz" <Luz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dynablaster-revenge: Init at unstable-2022-04-15
Date: Sun, 27 Mar 2022 21:06:48 +0000
Message-ID: <165781.c1080019151@nixpkgs.nixlore.dev>
In-Reply-To: <165781@nixpkgs.nixlore.dev>
References: <165781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165781#issuecomment-1080019151
X-GitHub-Login: Luz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi guys, very good inputs, thanks a lot!

Regarding the headless build, are you sure you want to include this? I'd rather omit it, since even the non-server version is able to host games.
Very nice would have been to include the two binaries (client and server) into one single package, but I could not figure out how the nix syntax should have been for this solution.
