From: "maydayv7" <maydayv7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Printer is not recognized when SANE is enabled
Date: Sat, 27 Nov 2021 12:30:12 +0000
Message-ID: <147217.c980570445@nixpkgs.nixlore.dev>
In-Reply-To: <147217@nixpkgs.nixlore.dev>
References: <147217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147217#issuecomment-980570445
X-GitHub-Login: maydayv7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes. initially, in order to enable the scanning functionality, a reboot was required. But the connection to the printer was established by simply disabling the `hardware.sane` option and rebuilding
