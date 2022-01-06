From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rstudio-server: Initial commit for rstudio-server and associated wrapper
Date: Thu, 06 Jan 2022 05:21:45 +0000
Message-ID: <95831.c1006293663@nixpkgs.nixlore.dev>
In-Reply-To: <95831@nixpkgs.nixlore.dev>
References: <95831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95831#issuecomment-1006293663
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be better if you could squash this down to a couple of commits, one adding the rstudio-server expression and another adding the module + tests. There's now a conflict with the ids to resolve, just needs to be bumped.
