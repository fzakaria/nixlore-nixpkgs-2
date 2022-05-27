From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] prometheus-dmarc-exporter: don't use poetry2nix
Date: Fri, 27 May 2022 02:44:30 +0000
Message-ID: <174804.c1139227271@nixpkgs.nixlore.dev>
In-Reply-To: <174804@nixpkgs.nixlore.dev>
References: <174804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174804#issuecomment-1139227271
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Additionally there are no wheels downloaded from PyPi for this package.
> 
> So how are https://pypi.org/project/dataclasses-serialization/ and https://pypi.org/project/more-properties/ installed?

Oh I see they are overriden manually.
