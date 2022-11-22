From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: msmtp: msmtpq broken on darwin (ping)
Date: Tue, 22 Nov 2022 01:49:57 +0000
Message-ID: <195532.c1322899765@nixpkgs.nixlore.dev>
In-Reply-To: <195532@nixpkgs.nixlore.dev>
References: <195532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195532#issuecomment-1322899765
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry about the lack of clarity. Your workaround works of course, but it removes functionality on darwin, so I'd rather we do something like what is done in the referenced PR.
