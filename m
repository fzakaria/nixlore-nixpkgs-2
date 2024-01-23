From: "MangoIV" <MangoIV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hedgedoc manage_users looks for a git repository, fails to start
Date: Tue, 23 Jan 2024 22:33:19 +0000
Message-ID: <189213.c1907032838@nixpkgs.nixlore.dev>
In-Reply-To: <189213@nixpkgs.nixlore.dev>
References: <189213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189213#issuecomment-1907032838
X-GitHub-Login: MangoIV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect this is because node can't find the required modules on nixos.
