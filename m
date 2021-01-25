From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] node-packages: updates, including node2nix 1.9.0
Date: Mon, 25 Jan 2021 08:24:57 +0000
Message-ID: <110394.c766640808@nixpkgs.nixlore.dev>
In-Reply-To: <110394@nixpkgs.nixlore.dev>
References: <110394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110394#issuecomment-766640808
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just noticed you targeted staging which is not needed with only a few hundred rebuilds. If you change the base branch to master we should be good to go.
