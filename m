From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] agda: install literate files
Date: Sun, 31 May 2020 11:49:19 +0000
Message-ID: <89245.c636460392@nixpkgs.nixlore.dev>
In-Reply-To: <89245@nixpkgs.nixlore.dev>
References: <89245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89245#issuecomment-636460392
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It would be very easy to add, I am more worried about making the documentation not confusing

I suppose a line could be put in saying these can be overriden by an `extensions` attribute. lmk if you think this would be useful. It's still possible to use a custom `installPhase` in edge cases
