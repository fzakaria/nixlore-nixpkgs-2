From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [22.11] harfbuzz: add patch for CVE-2023-25193
Date: Thu, 16 Feb 2023 21:10:22 +0000
Message-ID: <216513.c1433718477@nixpkgs.nixlore.dev>
In-Reply-To: <216513@nixpkgs.nixlore.dev>
References: <216513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216513#issuecomment-1433718477
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Major new features introduce new bugs and quirks. It's not just API stability that keeps distributions from jumping major versions. And NixOS is far from alone - if bumping to 7.0.0 is the only sensible thing to do then Fedora, Ubuntu, Debian, opensuse, alpine et al are all defying this for their stable releases too. In fact, we'd be the odd ones out. https://repology.org/project/harfbuzz/versions
