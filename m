From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsWrapper: fix mishandling of empty package list
Date: Thu, 21 Apr 2022 20:11:45 +0000
Message-ID: <169316.c1105711039@nixpkgs.nixlore.dev>
In-Reply-To: <169316@nixpkgs.nixlore.dev>
References: <169316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169316#issuecomment-1105711039
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe there should be a comment in the following location to remind people to keep the two wrappers in sync.

I can add it while we are at it but it could break more than it fixes. I am clueless on wether or not native compilation even works on darwin.
