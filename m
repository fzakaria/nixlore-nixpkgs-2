From: "RyanGibb" <RyanGibb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gitea doesn't work for user other than `gitea`
Date: Mon, 21 Nov 2022 11:05:12 +0000
Message-ID: <201672.c1321879589@nixpkgs.nixlore.dev>
In-Reply-To: <201672@nixpkgs.nixlore.dev>
References: <201672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201672#issuecomment-1321879589
X-GitHub-Login: RyanGibb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> why should gitea not run under the gitea user?

Personally, I want the urls to my git repositories to be `git@<domain>:<user>/<repo>` in case I want to switch to another git hosting service in the future.
