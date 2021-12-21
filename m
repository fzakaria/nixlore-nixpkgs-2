From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 108: webkitgtk-2.32.4: 1 advisory [5.3]
Date: Tue, 21 Dec 2021 19:24:25 +0000
Message-ID: <147911.c999035100@nixpkgs.nixlore.dev>
In-Reply-To: <147911@nixpkgs.nixlore.dev>
References: <147911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147911#issuecomment-999035100
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe that a backport of https://github.com/NixOS/nixpkgs/pull/142749 will suffice. I am not running on the nixos-21.05. So I can't test unless I spin up some VMs and that takes time.
But 21.05 is reaching EOL at the end of the month so I'm not sure how many people would benefit the update...
