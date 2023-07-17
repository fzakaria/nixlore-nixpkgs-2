From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixpkgs manual: Don't render Contributing section
Date: Mon, 17 Jul 2023 21:57:09 +0000
Message-ID: <244056.c1638941692@nixpkgs.nixlore.dev>
In-Reply-To: <244056@nixpkgs.nixlore.dev>
References: <244056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244056#issuecomment-1638941692
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another unrelated reason for doing this: By talking about the file structure from the rendered manual, we make the weak implication that the file structure is part of the API and stable, when it really shouldn't be.
