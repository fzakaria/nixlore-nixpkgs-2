From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nim: 1.2.6 -> 1.4.0
Date: Thu, 26 Nov 2020 12:35:51 +0000
Message-ID: <100826.c734273829@nixpkgs.nixlore.dev>
In-Reply-To: <100826@nixpkgs.nixlore.dev>
References: <100826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100826#issuecomment-734273829
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can we leave `nimble` as is here, and extract it later?

After this change nimble isn't packaged at all. This would be very confusing to me as a user when I'm used to having nimble installed as part of the nim package.
