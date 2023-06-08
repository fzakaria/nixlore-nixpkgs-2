From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Browserpass native binary doesn't work
Date: Thu, 08 Jun 2023 23:24:33 +0000
Message-ID: <236074.c1583584699@nixpkgs.nixlore.dev>
In-Reply-To: <236074@nixpkgs.nixlore.dev>
References: <236074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236074#issuecomment-1583584699
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That commit was introduced in 1.20, so presumably it is the source of the breakage, not the fix. (I haven't tested anything, I barely understand what the issue is)
