From: "aaronjheng" <aaronjheng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: temporal-cli lacks Hydra job for Darwin
Date: Fri, 14 Jul 2023 03:32:19 +0000
Message-ID: <243087.c1635217035@nixpkgs.nixlore.dev>
In-Reply-To: <243087@nixpkgs.nixlore.dev>
References: <243087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243087#issuecomment-1635217035
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the report. I tried it myself and indeed encountered an issue. However, what's strange is that the build on the master branch doesn't have any problems, even though there aren't any significant differences in the definitions between these two branches. I will investigate this issue further later on.
