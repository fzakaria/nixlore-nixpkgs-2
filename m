From: "EXtremeExploit" <EXtremeExploit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vita3k: init at 2022-10-09
Date: Wed, 12 Oct 2022 12:40:46 +0000
Message-ID: <195556.c1276107156@nixpkgs.nixlore.dev>
In-Reply-To: <195556@nixpkgs.nixlore.dev>
References: <195556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195556#issuecomment-1276107156
X-GitHub-Login: EXtremeExploit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I might also work on changing how modules are checked if they are inited, in hopes `leaveDotGit` is not necessary and for it to require less workarounds overall. just trying to make this pkg be as painless as possible :pray:. Hows checking if the folder has ANY file instead of checking for the .git folder?
