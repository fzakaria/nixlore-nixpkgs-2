From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] displaylink: 5.3.1 -> 5.4.0 (+evdi)
Date: Tue, 20 Apr 2021 12:12:56 +0000
Message-ID: <119664.c823223645@nixpkgs.nixlore.dev>
In-Reply-To: <119664@nixpkgs.nixlore.dev>
References: <119664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119664#issuecomment-823223645
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @nshalman ready for testing another round of DisplayLink? :)
> 
> I don't currently have a system set up for testing this. :(
> Does either of these commits depend on the other? Should they be upgraded in lockstep together and thus in a single commit?

They depend on each other, but I think we have to keep them separate. At least that is what I got from `#nixos-dev` :)
