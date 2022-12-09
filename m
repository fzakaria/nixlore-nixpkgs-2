From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azure-cli: use the same syntax than other packages
Date: Fri, 09 Dec 2022 15:33:32 +0000
Message-ID: <205300.c1344450942@nixpkgs.nixlore.dev>
In-Reply-To: <205300@nixpkgs.nixlore.dev>
References: <205300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205300#issuecomment-1344450942
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I changed the commit to be more in sync with the title. Another advantage of this syntax is that original packages can change from sha256 to hash it will survive. So this version is more acceptable to land.
