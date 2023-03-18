From: "mrene" <mrene@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sdrangel: fix darwin build
Date: Sat, 18 Mar 2023 17:25:11 +0000
Message-ID: <220893.c1474920495@nixpkgs.nixlore.dev>
In-Reply-To: <220893@nixpkgs.nixlore.dev>
References: <220893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220893#issuecomment-1474920495
X-GitHub-Login: mrene
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did a check check and the 24 package build failiures above are also all broken on master (most due to broken transitive deps on aarch64-darwin).
