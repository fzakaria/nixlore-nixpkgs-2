From: "pingiun" <pingiun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon: add RAILS_ROOT to mastodon-env
Date: Sat, 19 Feb 2022 15:33:27 +0000
Message-ID: <160910.c1046044152@nixpkgs.nixlore.dev>
In-Reply-To: <160910@nixpkgs.nixlore.dev>
References: <160910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160910#issuecomment-1046044152
X-GitHub-Login: pingiun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@erictapen maybe you can tell me how to run the mastodon-env command? I got this before I added the packages to the system environment:

```
[root@bigarm:~]# sudo -u mastodon mastodon-env tootctl accounts modify pingiun --role admin
sudo: mastodon-env: command not found
```
