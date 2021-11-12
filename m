From: "xave" <xave@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ocrmypdf package for M1
Date: Fri, 12 Nov 2021 16:08:38 +0000
Message-ID: <145028.c967232506@nixpkgs.nixlore.dev>
In-Reply-To: <145028@nixpkgs.nixlore.dev>
References: <145028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145028#issuecomment-967232506
X-GitHub-Login: xave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi. It would be more helpful if one of you has a command to automatically capture the output.

What I would typically do is run `command >> log.txt`. That isn't working with nix-env. It just makes a blank file.  You both are more knowledgable about nix than I am. How would you capture the log in a simple command? Bash shell. Tmux.

This is truly a case of a brand new M1 installing nix as the only package manager trying to install a package from the nix repo.
