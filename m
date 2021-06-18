From: "pmenke-de" <pmenke-de@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] citrix_workspace: add 21.04.0.11
Date: Fri, 18 Jun 2021 15:28:45 +0000
Message-ID: <127254.c864118676@nixpkgs.nixlore.dev>
In-Reply-To: <127254@nixpkgs.nixlore.dev>
References: <127254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127254#issuecomment-864118676
X-GitHub-Login: pmenke-de
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It doesn't happen to me but admittedly my use is very simple so I may just not have hit the same thing for that reason.

Hm. Interesting. I do get these error right away when i start any application via the `selfservice` UI, or when i launch it directly via `storebrowse  -L Controller.Outlook https://$server/citrix/citrix-ui/discovery`.
So i guess if you use the application in any capacity, but the error doesn't occur for you, it may just be a problem on my end.

@Ma27, do you still have access to a citrix environment and care to also test this PR?
