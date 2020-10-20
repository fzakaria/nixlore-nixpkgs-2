From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.avahi: add avahi-with-resolved
Date: Tue, 20 Oct 2020 16:02:52 +0000
Message-ID: <100267.c712958589@nixpkgs.nixlore.dev>
In-Reply-To: <100267@nixpkgs.nixlore.dev>
References: <100267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100267#issuecomment-712958589
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar: Ah, okay, then the nested function is auto-called and evaluation works, that explains why it has worked for you.
