From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fluffychat: 1.10.0 -> 1.11.0, build from source
Date: Wed, 26 Apr 2023 07:27:15 +0000
Message-ID: <228282.c1522918069@nixpkgs.nixlore.dev>
In-Reply-To: <228282@nixpkgs.nixlore.dev>
References: <228282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228282#issuecomment-1522918069
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it really worth maintaining two copies? If it breaks, users can grab the old copy of Nixpkgs with `fetchFromGitHub` until it gets fixed.
