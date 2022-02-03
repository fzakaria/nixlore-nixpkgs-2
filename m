From: "kubukoz" <kubukoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] vscode-extensions: updates and new packages
Date: Thu, 03 Feb 2022 03:55:10 +0000
Message-ID: <157935.c1028577683@nixpkgs.nixlore.dev>
In-Reply-To: <157935@nixpkgs.nixlore.dev>
References: <157935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157935#issuecomment-1028577683
X-GitHub-Login: kubukoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also can we _please_ do something to make this less manual? Having a list of all this metadata would be a start - probably 99% of the extensions have an identical definition structure, others could be appended in a nix file manually. Having this, we could make scripts that automate updating all of this in a git-friendly way.

Happy to start implementing this if it sounds like a good idea.
