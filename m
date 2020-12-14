From: "meatcar" <meatcar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.sqlite-utils: depend on sqlite-fts4
Date: Mon, 14 Dec 2020 00:58:40 +0000
Message-ID: <104253.c744105562@nixpkgs.nixlore.dev>
In-Reply-To: <104253@nixpkgs.nixlore.dev>
References: <104253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104253#issuecomment-744105562
X-GitHub-Login: meatcar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for taking a look, I agree this PR is pretty confusing at the moment. I was just going to poke it awake earlier today when I saw the merge conflict, and had to run.

Is there a better way I can clarify the confusion through the commit history? Should I revert b8c6488 instead, to keep the changes together and more atomic?

I have a hunch on how to fix the tests, I'll test it as soon as I get back to my pc.
