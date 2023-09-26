From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildFHSEnvBubblewrap: preserve pname, version
Date: Tue, 26 Sep 2023 14:05:19 +0000
Message-ID: <257316.r1644370286@nixpkgs.nixlore.dev>
In-Reply-To: <257316@nixpkgs.nixlore.dev>
References: <257316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257316#pullrequestreview-1644370286
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

runCommand is intentionally simple I believe and we already put the name in it. Not sure what the policy is on this but I'm not against it.
