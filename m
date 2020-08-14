From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitoxide: init at 0.3.0
Date: Fri, 14 Aug 2020 14:25:59 +0000
Message-ID: <95418.c674100758@nixpkgs.nixlore.dev>
In-Reply-To: <95418@nixpkgs.nixlore.dev>
References: <95418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95418#issuecomment-674100758
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > If you want to, you can add a `Fixes:` line to your commit. That will to github closing that issue when the commit is merged.
> 
> @pstn, I think `fix #95317` in this PR already does the job for GitHub, is it considered cleaner to do it in the commit message instead?

It’s helpful for people going through the commit history. It’s also nice to include the full issue URL (which GitHub will still recognise and even abbreviate in the UI!) so it’s clickable and clearer if we ever move to a different system.
