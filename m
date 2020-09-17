From: "wkral" <wkral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.word2vec: fix build
Date: Thu, 17 Sep 2020 22:14:10 +0000
Message-ID: <98143.c694527597@nixpkgs.nixlore.dev>
In-Reply-To: <98143@nixpkgs.nixlore.dev>
References: <98143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98143#issuecomment-694527597
X-GitHub-Login: wkral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No problem, I'll add gcc, looks like it's in the python code, so yeah can't just override it with make flags. 

> I still get 3 test failures on macos 10.14.

Which 3 are those? Maybe I can figure out why.
