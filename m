From: "ccellado" <ccellado@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyvips: init at 2.1.12
Date: Sat, 26 Sep 2020 20:51:55 +0000
Message-ID: <98866.c699546585@nixpkgs.nixlore.dev>
In-Reply-To: <98866@nixpkgs.nixlore.dev>
References: <98866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98866#issuecomment-699546585
X-GitHub-Login: ccellado
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer i've tried all of your suggestions and the package doesn't build anymore.

My original recipe should see at compile time the pkgconfig files, now it says 
"ERROR: Could not find a version that satisfies the requirement pkgconfig (from versions: none)
ERROR: No matching distribution found for pkgconfig"
