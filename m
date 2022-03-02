From: "Leixb" <Leixb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustdesk: init at 1.1.8
Date: Wed, 02 Mar 2022 15:58:16 +0000
Message-ID: <160782.c1057089232@nixpkgs.nixlore.dev>
In-Reply-To: <160782@nixpkgs.nixlore.dev>
References: <160782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160782#issuecomment-1057089232
X-GitHub-Login: Leixb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lelongg I have added `wrapGAppsHook`, does it make a difference?

In both my machines the package works in both my machines and I have been using it for a while. I don't see what could be causing these errors, nor can I reproduce them.

I also uploaded the flake I was using before to run `rustdesk` to a GitHub repo, maybe that works in the meantime: https://github.com/Leixb/rustdesk-flake

Otherwise, I will ask around in discourse tonight, since I am out of ideas.
