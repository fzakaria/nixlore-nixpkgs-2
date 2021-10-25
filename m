From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2021-10-15
Date: Mon, 25 Oct 2021 21:13:41 +0000
Message-ID: <141684.c951336515@nixpkgs.nixlore.dev>
In-Reply-To: <141684@nixpkgs.nixlore.dev>
References: <141684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141684#issuecomment-951336515
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you on ZFS? (I am. @dasJ is not, and also couldn't reproduce that failure as I recall.)

Multiple attempts also shouldn't be necessary - when I can reproduce one of the failures on a machine, it happens every time. So I suspect the issue is hardware or filesystem or kernel dependent.
