From: "GenericNerdyUsername" <GenericNerdyUsername@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetbrains: add plugin support
Date: Sun, 09 Jul 2023 13:31:59 +0000
Message-ID: <240521.c1627717177@nixpkgs.nixlore.dev>
In-Reply-To: <240521@nixpkgs.nixlore.dev>
References: <240521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240521#issuecomment-1627717177
X-GitHub-Login: GenericNerdyUsername
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thank you for the tracker link, I didn't know that there is an easy way to check that!
> 
> @GenericNerdyUsername, do you think the plugin support need tinkering after each update?

I think it would make sense for the ide update script to automatically call the plugin update script after its done, or at least print something for the user
