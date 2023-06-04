From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-pw: init at 2.6.0
Date: Sun, 04 Jun 2023 17:38:50 +0000
Message-ID: <235918.c1575651713@nixpkgs.nixlore.dev>
In-Reply-To: <235918@nixpkgs.nixlore.dev>
References: <235918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235918#issuecomment-1575651713
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I believe it makes sense as this is a cheap way to test even a Python application.

But it's not a useful test, because it's not testing something any end user is going to care about.  If you're looking for a cheap test, what about something like testers.testVersion?
