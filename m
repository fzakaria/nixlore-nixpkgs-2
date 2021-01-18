From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Extend zabbix-server module to initialize remote databases
Date: Mon, 18 Jan 2021 03:55:11 +0000
Message-ID: <109654.c761963316@nixpkgs.nixlore.dev>
In-Reply-To: <109654@nixpkgs.nixlore.dev>
References: <109654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109654#issuecomment-761963316
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think there are a number of ways to do this, but I'm not convinced that the `zabbixServer` module is the right place to do it.

What issues did you have with an `init-db` unit?
