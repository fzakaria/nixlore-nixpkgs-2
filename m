From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] crater: init at 6.0.6
Date: Thu, 10 Nov 2022 12:49:33 +0000
Message-ID: <200379.c1310232535@nixpkgs.nixlore.dev>
In-Reply-To: <200379@nixpkgs.nixlore.dev>
References: <200379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200379#issuecomment-1310232535
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe we can get this inital state merged and fix bugs in case they occur on later usage :)

I'm not sure you understood @MatthewCroughan correctly. These aren't tiny little incidental bugs that we can ship and then hopefully fix later. We're talking about the application entirely breaking and no reasonable way to work around this currently proposed. Sure, there can be a solution, but we need to have that solution in place before merging this. This PR is definitely a work in progress.

I will take a look when I have some time.
