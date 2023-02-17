From: "dlip" <dlip@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] turbo: init at 1.7.0
Date: Fri, 17 Feb 2023 06:26:11 +0000
Message-ID: <200788.c1434158181@nixpkgs.nixlore.dev>
In-Reply-To: <200788@nixpkgs.nixlore.dev>
References: <200788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200788#issuecomment-1434158181
X-GitHub-Login: dlip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've simplified the build to just build turborepo which was the main binary causing issues on nixos, the others seem to be ok when installed via npm.
