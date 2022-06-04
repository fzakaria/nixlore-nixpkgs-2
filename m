From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elasticsearch-plugins: 7.16.1 -> 7.17.4
Date: Sat, 04 Jun 2022 15:13:22 +0000
Message-ID: <176257.c1146631617@nixpkgs.nixlore.dev>
In-Reply-To: <176257@nixpkgs.nixlore.dev>
References: <176257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176257#issuecomment-1146631617
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thefloweringash I've tested building them, and at least they're building fine. But "analysis-lemmagen" and "search-guard" never saw releases for 7.17.4 (the latest in the 7.17 series was `7.17.3`, for them both). Not sure what to do with them...
