From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xk6: init at 0.6.1
Date: Mon, 09 May 2022 19:44:33 +0000
Message-ID: <163018.c1121505776@nixpkgs.nixlore.dev>
In-Reply-To: <163018@nixpkgs.nixlore.dev>
References: <163018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163018#issuecomment-1121505776
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reason the wrapping is not allowed (since references to the go compiler are probably in disallowedReferences), leading to the checks failing.
