From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fzf: 0.30.0 -> 0.31.0
Date: Fri, 22 Jul 2022 17:01:35 +0000
Message-ID: <182343.c1192770335@nixpkgs.nixlore.dev>
In-Reply-To: <182343@nixpkgs.nixlore.dev>
References: <182343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182343#issuecomment-1192770335
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have no strong objections but would note that what is and isn't a "breaking change" is often a very fuzzy line and our "guidelines" on this are so broad and vague as to me, in my opinion, completely useless. And if something _is_ going to be backported it's important to make sure it gets at least as much testing across different platforms as it did at release time.
