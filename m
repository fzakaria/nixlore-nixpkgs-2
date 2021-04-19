From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gopls: fix privacy breach
Date: Mon, 19 Apr 2021 21:08:04 +0000
Message-ID: <119861.c822785827@nixpkgs.nixlore.dev>
In-Reply-To: <119861@nixpkgs.nixlore.dev>
References: <119861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119861#issuecomment-822785827
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Agreed. We do disable telemetry when we can but here it just exposes what tool is being used, and not even the version. When putting the maintenance of the patch in balance, it doesn't seem worth it to me.
