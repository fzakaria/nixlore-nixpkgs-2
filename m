From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: teams-for-linux: JavaScript TypeError "properties of undefined (reading 'play')"
Date: Fri, 10 Feb 2023 03:06:36 +0000
Message-ID: <215593.c1425113872@nixpkgs.nixlore.dev>
In-Reply-To: <215593@nixpkgs.nixlore.dev>
References: <215593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215593#issuecomment-1425113872
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I'm surprised I haven't had this issue (and I also use sway/pipewire). I'll look into it some time in the next few days if no one else figures it out first

I also planned to update the package to 1.0.49 which may fix it, but that update is waiting on #214062 because of changes to the yarn.lock that need newer parsing for lockfile fixup
