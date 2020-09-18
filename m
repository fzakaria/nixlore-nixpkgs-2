From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.irc: fix build
Date: Fri, 18 Sep 2020 21:13:36 +0000
Message-ID: <98232.c695089183@nixpkgs.nixlore.dev>
In-Reply-To: <98232@nixpkgs.nixlore.dev>
References: <98232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98232#issuecomment-695089183
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You wouldn't mind adding a `pythonImportsCheck = [ "irc" ]` to this one would you? Seeing as it has no tests...
