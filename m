From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python blackd not working
Date: Tue, 14 Feb 2023 19:25:19 +0000
Message-ID: <216346.c1430264988@nixpkgs.nixlore.dev>
In-Reply-To: <216346@nixpkgs.nixlore.dev>
References: <216346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216346#issuecomment-1430264988
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, as the message shows, it's optional functionality for which you need another package. You can use `python3.withPackages` for that.
