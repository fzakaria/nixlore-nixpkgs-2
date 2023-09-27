From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] comic-mandown: init at 1.5.0
Date: Wed, 27 Sep 2023 08:54:01 +0000
Message-ID: <245353.c1736984872@nixpkgs.nixlore.dev>
In-Reply-To: <245353@nixpkgs.nixlore.dev>
References: <245353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245353#issuecomment-1736984872
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have moved `mandown` into a python package, so that we can use `toPythonApplication` instead.

`mandown` does have a basic Python interface too.
