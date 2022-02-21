From: "Prillan" <Prillan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs packages: machine+hand updated at 2022-02-17
Date: Mon, 21 Feb 2022 09:25:20 +0000
Message-ID: <160517.c1046648645@nixpkgs.nixlore.dev>
In-Reply-To: <160517@nixpkgs.nixlore.dev>
References: <160517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160517#issuecomment-1046648645
X-GitHub-Login: Prillan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure what the process is for emacs packages, but could this be backported to 21.11? Some packages are currently broken there (e.g. `project`) as the tar hash has changed on elpa. Or should I issue a separate PR targeting 21.11 fixing that?
