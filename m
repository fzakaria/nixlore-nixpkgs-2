From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] url-bot-rs: init at 0.3.1; nixos/url-bot-rs: init
Date: Mon, 13 Dec 2021 18:47:30 +0000
Message-ID: <105315.c992766434@nixpkgs.nixlore.dev>
In-Reply-To: <105315@nixpkgs.nixlore.dev>
References: <105315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105315#issuecomment-992766434
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From https://github.com/mweinelt/nixpkgs/pull/4#issuecomment-992758565

> The key thing it addresses, however, which I do think is essential (at least for my uses), is the facility to specify connections to multiple servers. As a service this is essential for anything more than a simple single irc network deployment.

Is there a good example of a module that supports multiple instances? From what I remember people always just went with NixOS containers to side-step this issue.
