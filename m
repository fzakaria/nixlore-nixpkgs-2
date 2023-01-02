From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.builder: Instruct user not to disable firewall
Date: Mon, 02 Jan 2023 20:06:50 +0000
Message-ID: <208792.c1369177938@nixpkgs.nixlore.dev>
In-Reply-To: <208792@nixpkgs.nixlore.dev>
References: <208792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208792#issuecomment-1369177938
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Note: The first time you run this macOS will ask you if you want to open your
> firewall to accept incoming connections.  You can deny that request because it
> is not necessary to open your firewall to use the builder.

I wasn't able to repro this, FWIW. (Is the macOS firewall opt-in?)
