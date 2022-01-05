From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eclipses: Refactor eclipse plugin support to leverage p2
Date: Wed, 05 Jan 2022 01:13:43 +0000
Message-ID: <148006.c1005298520@nixpkgs.nixlore.dev>
In-Reply-To: <148006@nixpkgs.nixlore.dev>
References: <148006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148006#issuecomment-1005298520
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I think I agree that we need some documentation updates.  The errors I'm seeing are, I think, good progress.  But, it's not at all obvious to me how to go about resolving them.  I think I need to declare the plugin's dependencies explicitly somehow, but I don't know how to do that.  And I expect other users might run into similar problems.
