From: "beezow" <beezow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bass: init at 1.0
Date: Sat, 19 Mar 2022 04:34:48 +0000
Message-ID: <164360.c1072938556@nixpkgs.nixlore.dev>
In-Reply-To: <164360@nixpkgs.nixlore.dev>
References: <164360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164360#issuecomment-1072938556
X-GitHub-Login: beezow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would suggest using the latest commit or ask the maintainer to tag a new release, as the only release is from 2018, and about half of total commits are added since then.

Good catch!  I just grabbed the latest commit.  I changed the version in the derivation to `1.x`.  Since the package doesn't have a actual version number, is there a convention for this that I should be using?
