From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swaylock-fprintd: init at unstable-20230130
Date: Wed, 26 Apr 2023 20:30:04 +0000
Message-ID: <226519.r1402750971@nixpkgs.nixlore.dev>
In-Reply-To: <226519@nixpkgs.nixlore.dev>
References: <226519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226519#pullrequestreview-1402750971
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I gave it a quick review but it'd be great if someone else could handle this.
IMO it's also not ideal that there's no stable release yet and I wonder how actively it'll get updated / for how long it'll get maintained.
It might also make sense to override the swaylock package instead of duplicating the code but I'm fine with it either way (IMO both variants have advantages and drawbacks).
