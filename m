From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc/rl-2211: document nsncd option
Date: Thu, 27 Oct 2022 16:01:23 +0000
Message-ID: <197986.c1293750184@nixpkgs.nixlore.dev>
In-Reply-To: <197986@nixpkgs.nixlore.dev>
References: <197986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197986#issuecomment-1293750184
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think the main issue I want to address with this note is _why_ we're switching to this alternate implementation. I know you left a note about glibc's impl not being able to disable caching, but like... I don't know.
> 
> I want to give you a clearer suggestion here, but I would like some more info first.
> 
> Why did we decide to switch? Are other distributions using this implementation? If not, what justification do we have for being on the bleeding edge by eventually making this the default?
> 
> I think that context would help me figure out what to say and how to say it.

https://github.com/NixOS/nixpkgs/issues/135888 should give some context. I still plan to publish some longer horror story somewhere;-)
