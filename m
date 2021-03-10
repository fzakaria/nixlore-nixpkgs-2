From: "fx-chun" <fx-chun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update polar-bookshelf to 1.100.14
Date: Wed, 10 Mar 2021 03:11:34 +0000
Message-ID: <115163.c794795223@nixpkgs.nixlore.dev>
In-Reply-To: <115163@nixpkgs.nixlore.dev>
References: <115163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115163#issuecomment-794795223
X-GitHub-Login: fx-chun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the PR updating it to the last version; I will test it soon.

I'm inclined to just keep updating the current derivation to avoid creating a new package in the top level, but it seems like it's a significant enough change to create a `polar-bookshelf-2`; that feels OK to me as long as the original package keeps working.
