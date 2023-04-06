From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] regreet: run through dbus
Date: Thu, 06 Apr 2023 09:51:17 +0000
Message-ID: <222826.c1498788519@nixpkgs.nixlore.dev>
In-Reply-To: <222826@nixpkgs.nixlore.dev>
References: <222826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222826#issuecomment-1498788519
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I had to create a new branch, cherry pick and rebase because when I tried to run the interactive rebase there were about 2000 commits... not sure what I did wrong but I think this looks OK, lmk if theres anything else I need to change

That happened because of the merge commits. They brought in a plethora of unrelated commits.
