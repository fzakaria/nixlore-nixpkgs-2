From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.11] nncp: 7.7.0 -> 8.0.2
Date: Thu, 23 Dec 2021 15:33:57 +0000
Message-ID: <151591.c1000380373@nixpkgs.nixlore.dev>
In-Reply-To: <151591@nixpkgs.nixlore.dev>
References: <151591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151591#issuecomment-1000380373
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > This update introduces an encrypted packet format that is incompatible with releases older than 8.0.0.
> 
> I am not sure if this is a good candidate to backport them.

Usually if there are updates to a network protocol I backport them.
