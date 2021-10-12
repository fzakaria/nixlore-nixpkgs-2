From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] teamviewer: fix #96633, #44307 and #97148 + 15.15.5 -> 15.18.5 -> 15.22.3
Date: Tue, 12 Oct 2021 17:38:37 +0000
Message-ID: <140076.c941227266@nixpkgs.nixlore.dev>
In-Reply-To: <140076@nixpkgs.nixlore.dev>
References: <140076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140076#issuecomment-941227266
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you squash all the commits other than the `15.22.3` update https://git-rebase.io/#squash otherwise i'll have to squash when i merge and then you wont be able to backport as easily

Yes, I know how to squash however, each of these changeset really are standalone changes that fix distinct unrelated issues atomically. Is that really advisable to squash and if so, do you have a ref to some contributing doc that describe this per PR squash requisite? What kind of name would you give this changeset so that it fits contributing guidelines?
