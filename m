From: "sinavir" <sinavir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] netbox-agent: init at unstable-2023-03-19
Date: Fri, 22 Mar 2024 18:41:14 +0000
Message-ID: <244549.c2015700219@nixpkgs.nixlore.dev>
In-Reply-To: <244549@nixpkgs.nixlore.dev>
References: <244549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244549#issuecomment-2015700219
X-GitHub-Login: sinavir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now only a test is missing but I am going first to test more thouroughly on several real machines (developing a test is quite long for me since it takes ~5minutes to spin up netbox inside a test on my machine). I bumped the version to the master branch of netbox-agent since the last release is quite old and several fixes for newer versions of netbox are in master but not in the last release.
