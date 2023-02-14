From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] palemoon-bin: init at 32.0.0
Date: Tue, 14 Feb 2023 21:58:13 +0000
Message-ID: <216029.c1430429526@nixpkgs.nixlore.dev>
In-Reply-To: <216029@nixpkgs.nixlore.dev>
References: <216029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216029#issuecomment-1430429526
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is Pale Moon even maintained? I'm not sure how I feel about shipping packages in-tree that we can't even build because their build system (by association) is EOL...

Maybe a flake would be best?
