From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: krop core dumps when attempting to crop a PDF
Date: Tue, 23 Apr 2024 23:38:03 +0000
Message-ID: <226012.c2073659368@nixpkgs.nixlore.dev>
In-Reply-To: <226012@nixpkgs.nixlore.dev>
References: <226012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226012#issuecomment-2073659368
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@leenaars, since upstream hasn't released an update with the commit which fixes this issue, would you consider updating the Nix package to use a commit as the version, rather than using the "0.6.0" tag?

You can probably use the current master as the commit.
