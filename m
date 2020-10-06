From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Rgxg: init at 0.1.2
Date: Tue, 06 Oct 2020 07:53:19 +0000
Message-ID: <99422.c704097675@nixpkgs.nixlore.dev>
In-Reply-To: <99422@nixpkgs.nixlore.dev>
References: <99422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99422#issuecomment-704097675
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `leaveDotGit=true; ` inside fetchFromGitHub.

It's considered back practice from the point of reproducibility: https://github.com/NixOS/nixpkgs/issues/8567 .
