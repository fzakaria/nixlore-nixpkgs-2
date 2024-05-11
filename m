From: "wuyoli" <wuyoli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: syncthing with fixed key sets wrong permissions on key file
Date: Sat, 11 May 2024 15:23:32 +0000
Message-ID: <244059.c2105931903@nixpkgs.nixlore.dev>
In-Reply-To: <244059@nixpkgs.nixlore.dev>
References: <244059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244059#issuecomment-2105931903
X-GitHub-Login: wuyoli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had another look at it in my configuration, it works now (I believe my mistake was that i set key, cert AND configDir, though I'm not sure about this)
