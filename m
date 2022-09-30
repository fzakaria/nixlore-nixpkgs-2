From: "dwf" <dwf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] novnc: correctly install and point to `websockify`
Date: Fri, 30 Sep 2022 00:31:19 +0000
Message-ID: <188901.c1262967839@nixpkgs.nixlore.dev>
In-Reply-To: <188901@nixpkgs.nixlore.dev>
References: <188901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188901#issuecomment-1262967839
X-GitHub-Login: dwf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Done. I concatenated to the list rather than simply added an element to make it clear that the `with` statement is scoped/meant for to the first part, not sure if this is considered good style or not.
