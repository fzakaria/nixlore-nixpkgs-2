From: "ghostbuster91" <ghostbuster91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] httpx: init at 0.43.3
Date: Wed, 04 Oct 2023 09:00:55 +0000
Message-ID: <258830.c1746442750@nixpkgs.nixlore.dev>
In-Reply-To: <258830@nixpkgs.nixlore.dev>
References: <258830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258830#issuecomment-1746442750
X-GitHub-Login: ghostbuster91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

there is no graalvm17 anymore, and the project simply doesn't build against jdk21 hence I am closing this PR. If anyone came here looking for a nix wrapper around httpx I created a separate flake here: https://github.com/ghostbuster91/nix-httpx
