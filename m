From: "roedals" <roedals@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] plasma5: 5.21.5 -> 5.22
Date: Sat, 10 Jul 2021 15:26:49 +0000
Message-ID: <127389.c877655615@nixpkgs.nixlore.dev>
In-Reply-To: <127389@nixpkgs.nixlore.dev>
References: <127389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127389#issuecomment-877655615
X-GitHub-Login: roedals
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since any potential Wayland issues are strictly speaking part of NixOS/nixpkgs#117102 and not this PR, I suggest ensuring that this PR works (and it seems it does, at least for the most part) and then worrying about Wayland issues later (after this is merged).
