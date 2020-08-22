From: "ingenieroariel" <ingenieroariel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hasura: 1.2.1 -> 1.3.1-beta.1
Date: Sat, 22 Aug 2020 22:53:55 +0000
Message-ID: <95369.c678705284@nixpkgs.nixlore.dev>
In-Reply-To: <95369@nixpkgs.nixlore.dev>
References: <95369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95369#issuecomment-678705284
X-GitHub-Login: ingenieroariel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I implemented the changes but feel a bit weird because I cannot run it locally since the .yaml file has not been processed. Is there a way for me to update the .nix file based on the .yaml file locally to test things out and make sure it still compiles with the requested changes?

Also, what do you use to know what is what in the very long lists? I just searched and deleted the package names that I wanted to mark unbroken assuming that was the only place they were listing, but it is strange, should I do something like yaml to json and then use jq.

Sorry for the somewhat dumb questions but I guess being sure about what you are submitting is a big part of the process and after the round of changes I feel less sure instead of the opposite.
