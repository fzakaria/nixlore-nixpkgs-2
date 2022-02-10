From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] super-productivity: update electron to version 13, as 11 is EOL
Date: Thu, 10 Feb 2022 21:09:04 +0000
Message-ID: <158838.c1035519846@nixpkgs.nixlore.dev>
In-Reply-To: <158838@nixpkgs.nixlore.dev>
References: <158838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158838#issuecomment-1035519846
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Makes sense, I submitted https://github.com/NixOS/nixpkgs/pull/159042. Unless an objection arises I think I'll just bump super-productivity on the release branch by basically backporting #159042, because a broken package due to lack of security is worse than a breaking change.
