From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.03] wordpress: 5.3.4 -> 5.5.1
Date: Tue, 06 Oct 2020 20:54:20 +0000
Message-ID: <99896.c704547078@nixpkgs.nixlore.dev>
In-Reply-To: <99896@nixpkgs.nixlore.dev>
References: <99896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99896#issuecomment-704547078
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Admittedly I've been out of the loop for a while but historically upstream has been very good about backporting any security fixes. OTOH upgrading between non-patch upgrades can be problematic so unless there's a pressing need I would personally hold off on a jump from 5.3.x to 5.5.x on a stable release branch.
Let's see if we can get any feedback from other maintainers.
