From: "RyanGibb" <RyanGibb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Matrix entry from manual does not work due to nginx' add_header restrictions
Date: Tue, 06 Feb 2024 14:53:33 +0000
Message-ID: <128506.c1929952210@nixpkgs.nixlore.dev>
In-Reply-To: <128506@nixpkgs.nixlore.dev>
References: <128506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128506#issuecomment-1929952210
X-GitHub-Login: RyanGibb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just ran into this. It seems like a flag configure, or at least disable, gixy would be a good idea.
