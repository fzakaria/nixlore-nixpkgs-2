From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Many updates
Date: Sat, 09 Jan 2021 02:12:08 +0000
Message-ID: <108801.c757078777@nixpkgs.nixlore.dev>
In-Reply-To: <108801@nixpkgs.nixlore.dev>
References: <108801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108801#issuecomment-757078777
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Moving files to more meaningful locations doesn't change the outputs. After all, if someone was crazy enough, all the packages could be put in a same directory...

Yeah, I know, but the reason I am saying this is because this makes the review easier.

For now, it is very difficult to understand what is changing because I can't really diff your changes thanks to the file you moved. If this was a separate commit I could look commit by commit to understand whats happening.
