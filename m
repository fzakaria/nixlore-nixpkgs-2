From: "atopuzov" <atopuzov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS modules: Secrets provided in arguments are exposed to unprivileged users
Date: Mon, 24 Jan 2022 10:38:47 +0000
Message-ID: <156400.c1019954901@nixpkgs.nixlore.dev>
In-Reply-To: <156400@nixpkgs.nixlore.dev>
References: <156400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156400#issuecomment-1019954901
X-GitHub-Login: atopuzov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @TLATER i took a look at `ttyd` [1] and it does not provide a way of using a file for the password. 

[1] https://github.com/tsl0922/ttyd
