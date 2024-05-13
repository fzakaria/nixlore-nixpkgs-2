From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wrong default Transmission directory causes service fail to start
Date: Mon, 13 May 2024 19:41:50 +0000
Message-ID: <258636.c2108664700@nixpkgs.nixlore.dev>
In-Reply-To: <258636@nixpkgs.nixlore.dev>
References: <258636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258636#issuecomment-2108664700
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Sepero, AFAICS it was fixed in https://github.com/NixOS/nixpkgs/pull/270034 and backported to `release-23.11` in https://github.com/NixOS/nixpkgs/pull/272957. Please update, I'm closing the issue, please reopen if the problem remains after that.
