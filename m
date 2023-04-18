From: "miangraham" <miangraham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `obs-studio` Browser Source - Hardware Acceleration not Enabled
Date: Tue, 18 Apr 2023 05:58:52 +0000
Message-ID: <226468.c1512480295@nixpkgs.nixlore.dev>
In-Reply-To: <226468@nixpkgs.nixlore.dev>
References: <226468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226468#issuecomment-1512480295
X-GitHub-Login: miangraham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the tip, @wozeparrot. Confirmed that it works here and that both arguments are needed to get that much green.

I don't see any reason we shouldn't at least have the libGL addition in there for everyone.
