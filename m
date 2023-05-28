From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ntfy: dynamic user + defaults
Date: Sun, 28 May 2023 15:07:20 +0000
Message-ID: <234498.c1566169083@nixpkgs.nixlore.dev>
In-Reply-To: <234498@nixpkgs.nixlore.dev>
References: <234498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234498#issuecomment-1566169083
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've successfully run this config on my machine.
Can someone with an existing instance test this config ? Just to know if there needs to be migration steps involved.
I think this is ready to merge.

One question related to the package, has anyone tried to build the node dependencies with buildnpmpackage ? Just thought it might be easier than having to commit the package.json file. I haven't checked the details though, so maybe it doesn't work.
