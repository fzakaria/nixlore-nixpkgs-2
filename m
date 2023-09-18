From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] php.packages.{box,castor}: build from source
Date: Mon, 18 Sep 2023 09:23:53 +0000
Message-ID: <255731.c1723044887@nixpkgs.nixlore.dev>
In-Reply-To: <255731@nixpkgs.nixlore.dev>
References: <255731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255731#issuecomment-1723044887
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Seems like I broke the castor completions, I'll look into it later
> 
> That's what I wanted to ask, you removed the small part to init castor before running the install shell completion part.

I also tried to add just that line back and it still didn't work. So I have to investigate further.
