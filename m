From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: servant: override use fixed (stale) hash for servant-sphinx-documentation
Date: Fri, 25 Dec 2020 19:45:31 +0000
Message-ID: <107455.c751285225@nixpkgs.nixlore.dev>
In-Reply-To: <107455@nixpkgs.nixlore.dev>
References: <107455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107455#issuecomment-751285225
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am afraid I don't know why that override is necessary either. Assuming that it *is* necessary, I don't see a better solution than updating that hash regularly. It kinda sucks, but I don't see any alternative.
