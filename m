From: "klemensn" <klemensn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/strings: add escapeSystemdArgs
Date: Thu, 02 Jun 2022 18:10:56 +0000
Message-ID: <175907.c1145165705@nixpkgs.nixlore.dev>
In-Reply-To: <175907@nixpkgs.nixlore.dev>
References: <175907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175907#issuecomment-1145165705
X-GitHub-Login: klemensn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > This diff just adds the libraries.
> 
> yes, but your examples look like your intention was to make escaping a task for the user. apologies if that was an incorrect assumption :)

Right, that was just to explain where i was coming from.

I think it's always good for users to have these tools, but ultimately the modules should simply take care of this.
