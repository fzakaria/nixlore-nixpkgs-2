From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux_6_1,linux_6_5: backport patch from 6.6 for NFS fix
Date: Sat, 23 Sep 2023 16:48:08 +0000
Message-ID: <256526.c1732362599@nixpkgs.nixlore.dev>
In-Reply-To: <256526@nixpkgs.nixlore.dev>
References: <256526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256526#issuecomment-1732362599
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Potentially? If fsuid=0 is so special we maybe should even test both.
