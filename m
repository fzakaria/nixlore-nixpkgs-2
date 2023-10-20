From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] hadoop: 3.3.5 -> 3.3.6, build container executor from source
Date: Fri, 20 Oct 2023 23:27:55 +0000
Message-ID: <256449.r1690981197@nixpkgs.nixlore.dev>
In-Reply-To: <256449@nixpkgs.nixlore.dev>
References: <256449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256449#pullrequestreview-1690981197
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The darwin eval and build fixes strikes me as odd, but i am unable to test. Is there reason to believe this will work on darwin? Is containerExecutor an optional dependency?
