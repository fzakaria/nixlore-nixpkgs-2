From: "shikanime" <shikanime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.dbt-core: init at 1.0.0
Date: Mon, 06 Dec 2021 21:48:24 +0000
Message-ID: <146767.c987263742@nixpkgs.nixlore.dev>
In-Reply-To: <146767@nixpkgs.nixlore.dev>
References: <146767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146767#issuecomment-987263742
X-GitHub-Login: shikanime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@risicle By any chance, do you have any idea about my current issue: the construction passes but the store always seems to be empty, I'm not sure how to interpret it. 

Update: Nvm, it seem like that the hash wasn't the correct one, but the fetchPypi didn't warn me about it.
