From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Retire committers who haven't contributed since 2022-01-01 (RFC55)
Date: Thu, 09 Mar 2023 22:16:33 +0000
Message-ID: <216177.c1462903722@nixpkgs.nixlore.dev>
In-Reply-To: <216177@nixpkgs.nixlore.dev>
References: <216177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216177#issuecomment-1462903722
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems to be me, from a security standpoint, it would be highly desirable to restrict self-merge rights to a very small number of highly trusted contributors (which probably should be counted on one hand), if any.

From a security point of view, this would be a pointless security theater with some real harm to development throughput. 

You cannot check for person-self-merges, only for the same-account merges. And we do have some fine contributions from fresh accounts.
