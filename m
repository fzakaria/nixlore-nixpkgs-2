From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.gradio: init at 3.20.1
Date: Sat, 05 Aug 2023 08:00:13 +0000
Message-ID: <241558.c1666432319@nixpkgs.nixlore.dev>
In-Reply-To: <241558@nixpkgs.nixlore.dev>
References: <241558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241558#issuecomment-1666432319
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Janik-Haag there are 2 potential improvements (1 formatting and one that could be discussed potentially later). Would you mind if we merged and kept those further improvements for a subsequent PR. The current patch is still in a "let's try it and we will see if we like it" state, so I would say it would be a good candidate to revisit this in 6 months.
gradio is a dependency used by many machine learning tools, there is value in having it available earlier than later.
Feel free to let me know if you disagree, no problem at all.
