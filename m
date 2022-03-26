From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dconf2nix: 0.0.11 -> 0.0.12
Date: Sat, 26 Mar 2022 15:00:06 +0000
Message-ID: <165737.c1079710881@nixpkgs.nixlore.dev>
In-Reply-To: <165737@nixpkgs.nixlore.dev>
References: <165737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165737#issuecomment-1079710881
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's trusting the updateScript knows what it is doing. Maybe it should still ban updates where the main version didn't change.
