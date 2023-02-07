From: "athas" <athas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Radeon RX 7900 XTX not supported
Date: Tue, 07 Feb 2023 09:24:52 +0000
Message-ID: <207552.c1420453621@nixpkgs.nixlore.dev>
In-Reply-To: <207552@nixpkgs.nixlore.dev>
References: <207552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207552#issuecomment-1420453621
X-GitHub-Login: athas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I used that featuremask to get rid of a latency issue in the system console.  I have not tested whether it is still necessary, or whether it was only necessary due to a quirk of my own hardware.  It might also be made unnecessary by an update to the kernel driver.
