From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cfdyndns: dynamic user and loadcredential
Date: Wed, 13 Sep 2023 14:29:40 +0000
Message-ID: <254555.c1717748839@nixpkgs.nixlore.dev>
In-Reply-To: <254555@nixpkgs.nixlore.dev>
References: <254555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254555#issuecomment-1717748839
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I just tested this on a linux-x86_64 machines and the logs are empty after running this. I'm guessing it's good news, and will report if any problems arise later. I don't want to merge this before getting a comment from either @colemickens or @nrdxp though.

There should be some logs, either about how your ip has been updated, or if the record is already up to date, it should report that.
