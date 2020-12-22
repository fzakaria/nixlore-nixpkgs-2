From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] task-spooler: init at 1.0.1
Date: Tue, 22 Dec 2020 20:54:50 +0000
Message-ID: <107381.c749771432@nixpkgs.nixlore.dev>
In-Reply-To: <107381@nixpkgs.nixlore.dev>
References: <107381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107381#issuecomment-749771432
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Sure there are nixpkgs with the same bin/ names, isn't it?

The only one I know of is 'parallel', which is provided by both moreutils and gnu-parallel. But both these tools have a similar idea behind them (although different UI). So it wasn't that difficult (for me) to select one. But I cannot select between moreutils 'ts' and task-spooler 'ts'. I need both. And I need them in my shell (in $PATH).
