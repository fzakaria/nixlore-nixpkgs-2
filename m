From: "johnjameswhitman" <johnjameswhitman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] todoman: disable failing test and unmark broken for darwin
Date: Wed, 08 Jun 2022 21:45:01 +0000
Message-ID: <176956.c1150445384@nixpkgs.nixlore.dev>
In-Reply-To: <176956@nixpkgs.nixlore.dev>
References: <176956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176956#issuecomment-1150445384
X-GitHub-Login: johnjameswhitman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tests do take a while to run when I build it locally. I'll take a look at how to disable -- out of curiosity, do you prefer that over extending the timeout because of resource contention on hydra?
