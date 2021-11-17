From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: avoid extra lines in pam files
Date: Wed, 17 Nov 2021 19:40:28 +0000
Message-ID: <145574.c971912405@nixpkgs.nixlore.dev>
In-Reply-To: <145574@nixpkgs.nixlore.dev>
References: <145574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145574#issuecomment-971912405
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> maybe creating a vm test which runs pamtester commands http://pamtester.sourceforge.net and various other command

I like the overall idea, I just wouldn't want to use a 15 year old tool hosted on an HTTP web site with a provider known for injecting stuff into the packages they host.
