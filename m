From: "thielema" <thielema@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update transitive-broken.yaml
Date: Wed, 19 Apr 2023 06:59:46 +0000
Message-ID: <226897.c1514226028@nixpkgs.nixlore.dev>
In-Reply-To: <226897@nixpkgs.nixlore.dev>
References: <226897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226897#issuecomment-1514226028
X-GitHub-Login: thielema
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > The disabled packages are missing in the current release 22.11 and I wanted to reactivate them.
> 
> I'm not quite sure I understand. It sounds like you want these packages fixed in 22.11, but why is this PR targeting `master`?

They are disabled in 22.11 and in master, so I suspect that they will be disabled in upcoming 23.05, too.

Sorry, I am not familiar with the release process. What can I do to make those packages ship with the next release?
