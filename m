From: "RicArch97" <RicArch97@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Systemd-boot loader takes very long to start
Date: Tue, 31 Jan 2023 20:37:02 +0000
Message-ID: <207295.c1411035487@nixpkgs.nixlore.dev>
In-Reply-To: <207295@nixpkgs.nixlore.dev>
References: <207295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207295#issuecomment-1411035487
X-GitHub-Login: RicArch97
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Solved with the systemd 252.4 update. Loader start time is now 2.233 seconds.
