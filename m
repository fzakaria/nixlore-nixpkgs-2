From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swm: init at 0.4.0-alpha1
Date: Mon, 03 Aug 2020 05:17:45 +0000
Message-ID: <94588.c667807972@nixpkgs.nixlore.dev>
In-Reply-To: <94588@nixpkgs.nixlore.dev>
References: <94588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94588#issuecomment-667807972
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > adding packages to nixpkgs where the derivation is defined in the source package
> 
> AFAIK this isn't allowed in `nixpkgs`?

Yea you're right, eval did not like it :disappointed: 

```
access to URI 'https://github.com/kalbasit/swm/archive/v0.4.0-alpha1.tar.gz' is forbidden in restricted mode
```
