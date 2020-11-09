From: "kloenk" <kloenk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: moodle: phpfpm times out
Date: Mon, 09 Nov 2020 13:26:19 +0000
Message-ID: <103187.c724011922@nixpkgs.nixlore.dev>
In-Reply-To: <103187@nixpkgs.nixlore.dev>
References: <103187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103187#issuecomment-724011922
X-GitHub-Login: kloenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

could not test that commit.

Shortly after a rollback to an older generation I got the same timeouts, but only if I have a valid ipv6 address on a nic. So I think it's more an ipv6 problem.
