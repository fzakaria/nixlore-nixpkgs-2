From: "ixmatus" <ixmatus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: 5.0.0 -> 5.1.0
Date: Fri, 30 Apr 2021 01:30:20 +0000
Message-ID: <121149.c829735061@nixpkgs.nixlore.dev>
In-Reply-To: <121149@nixpkgs.nixlore.dev>
References: <121149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121149#issuecomment-829735061
X-GitHub-Login: ixmatus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Will the 21.05 release include this change? If so, then I think this is a risky change for our users. Why not generalize the signal-desktop derivation and produce two, one which is a stable release and the other which is the beta release and allow users to choose if they want the beta release.
