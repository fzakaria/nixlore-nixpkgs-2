From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: clisp on x86_64-darwin in preConfigure
Date: Fri, 29 Sep 2023 15:52:13 +0000
Message-ID: <258050.c1741109602@nixpkgs.nixlore.dev>
In-Reply-To: <258050@nixpkgs.nixlore.dev>
References: <258050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258050#issuecomment-1741109602
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For context: afaik this was previously marked broken on all darwin systems, so this isn't a regression so much as "we could choose to mark x86_64-darwin broken again". It does work on aarch64-darwin.
