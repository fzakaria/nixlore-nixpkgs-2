From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/gitea-actions-runner: settings option to configure daemon
Date: Thu, 13 Jul 2023 12:27:08 +0000
Message-ID: <243252.c1634155705@nixpkgs.nixlore.dev>
In-Reply-To: <243252@nixpkgs.nixlore.dev>
References: <243252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243252#issuecomment-1634155705
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the config file can be used for label registration as well.
Meaning, it could and probably should replace the current registration logic.

I'll try to look more into this.
Feel free to ping me if you haven't heard back from me in a week :eyes: 
Thanks!

PS: Do you use actually use Gitea/Forgejo Actions? Because I decided against it, for now, until it's more polished.
