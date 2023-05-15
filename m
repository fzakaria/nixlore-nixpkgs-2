From: "bd-g" <bd-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] nixos/pam: add fingerprint auth ordering
Date: Mon, 15 May 2023 20:45:26 +0000
Message-ID: <229803.c1548549668@nixpkgs.nixlore.dev>
In-Reply-To: <229803@nixpkgs.nixlore.dev>
References: <229803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229803#issuecomment-1548549668
X-GitHub-Login: bd-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RaitoBezarius I saw you reviewed another Pam PR, could you take a look at this?

I noticed you wanted a test included on the  other PR - I'm not sure how to form an independent test for this PR that wouldn't be fluff, since it seems to be just an ordering thing. But I can write one up if you'd like.
