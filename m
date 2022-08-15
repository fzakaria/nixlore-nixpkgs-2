From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rathole: init at 0.4.3
Date: Mon, 15 Aug 2022 07:33:40 +0000
Message-ID: <185388.c1214709457@nixpkgs.nixlore.dev>
In-Reply-To: <185388@nixpkgs.nixlore.dev>
References: <185388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185388#issuecomment-1214709457
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I was hoping that only `Security` would be needed, but now I see that `CoreFoundation` is also needed, and there may be other. I guess I'll have to checkout the branch tomorrow and try until it builds, and then I'll comment what is needed.
