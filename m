From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Change owner of and update vimPlugins.nerdtree-git-plugin: init at 2020-09-11
Date: Sat, 31 Oct 2020 13:43:26 +0000
Message-ID: <97985.c719936003@nixpkgs.nixlore.dev>
In-Reply-To: <97985@nixpkgs.nixlore.dev>
References: <97985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97985#issuecomment-719936003
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @jonringer , as @unclechu mentioned, nerdtree-git-plugin version released with nixos-20.09 is incompatible with the version of the main plugin, nerdtree. Shouldn't this change be backported to 20.09 to fix the issue?
