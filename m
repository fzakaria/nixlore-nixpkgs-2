From: "Tchekda" <Tchekda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bird-lg : add package and create service
Date: Mon, 09 May 2022 12:35:34 +0000
Message-ID: <153481.c1121042824@nixpkgs.nixlore.dev>
In-Reply-To: <153481@nixpkgs.nixlore.dev>
References: <153481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153481#issuecomment-1121042824
X-GitHub-Login: Tchekda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Aside from the above comments I'll mention that it is [very unfortunate a configuration file doesn't exist](https://github.com/xddxdd/bird-lg-go/issues/52). You have to mirror all the existing command line options which is overly verbose and can drift from upstream. If you're not familiar with https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md you might find some value out of reading it. If you like what you see it is worth pinging upstream on the linked upstream issue.

@aanderse  That is a good idea, is it a mandatory change I need to make in order for my PR to be merged ?
