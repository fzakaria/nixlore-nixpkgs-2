From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] 1password-gui: fix crash opening file selector
Date: Thu, 22 Sep 2022 10:02:13 +0000
Message-ID: <192370.c1254803465@nixpkgs.nixlore.dev>
In-Reply-To: <192370@nixpkgs.nixlore.dev>
References: <192370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192370#issuecomment-1254803465
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just for interest: How does the provided glib relate to the needed gtk3 in buildInputs in the original issue/or how/why did you choose this solution? I was unable to reproduce the issue so I can't test the fix either except for breaking something.
