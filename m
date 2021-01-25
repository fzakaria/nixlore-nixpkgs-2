From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-big-picture: 1.0.0 -> 1.1.1
Date: Mon, 25 Jan 2021 00:19:20 +0000
Message-ID: <110201.c766467505@nixpkgs.nixlore.dev>
In-Reply-To: <110201@nixpkgs.nixlore.dev>
References: <110201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110201#issuecomment-766467505
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out that a wheel distribution doesn't include the tests, so we can't run them. I force pushed a commit that does that, and also includes a small cleanup. I hope you don't mind, @hartwork :)
