From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nginx: add cgit sub-service (v2)
Date: Thu, 21 Jan 2021 21:37:14 +0000
Message-ID: <110270.c764956957@nixpkgs.nixlore.dev>
In-Reply-To: <110270@nixpkgs.nixlore.dev>
References: <110270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110270#issuecomment-764956957
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've updated the Gist https://gist.github.com/hmenke/de2db3e303192a29e4bb6837e0bf48ff incorporating your changes, adding a second test, and simplifying the first one to only use a single node.  Then finally you should also rebase and squash your branch so that it looks like
```
* (HEAD) nixos/nginx: add cgit sub-service
* maintainers: add afix-space
```
