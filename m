From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] networking: Set networking.search to [domain] by default
Date: Mon, 10 Aug 2020 04:32:44 +0000
Message-ID: <94986.c671157407@nixpkgs.nixlore.dev>
In-Reply-To: <94986@nixpkgs.nixlore.dev>
References: <94986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94986#issuecomment-671157407
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think empty `networking.search` was also possible before? You mean enabling putting an empty search line into `resolv.conf`?
