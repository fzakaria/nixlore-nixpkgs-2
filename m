From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yosys: 0.12+54 -> 0.15
Date: Tue, 08 Mar 2022 14:52:14 +0000
Message-ID: <160342.c1061861623@nixpkgs.nixlore.dev>
In-Reply-To: <160342@nixpkgs.nixlore.dev>
References: <160342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160342#issuecomment-1061861623
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, it should be, since they are different attributes. We don't guarantee that intermediate commits aren't breaking, but as long as the whole PR isn't that is totally fine.
