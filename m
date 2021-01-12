From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] glibc: patch CVE-2019-25013
Date: Tue, 12 Jan 2021 13:50:08 +0000
Message-ID: <109089.c758666941@nixpkgs.nixlore.dev>
In-Reply-To: <109089@nixpkgs.nixlore.dev>
References: <109089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109089#issuecomment-758666941
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 20.09 should just track the glibc release/2.31/master branch like Unstable does.

I guess you describe here how it should be, not how it is?

From reading the code it is not clear to me how one should patch upstream commits other than I just did.
