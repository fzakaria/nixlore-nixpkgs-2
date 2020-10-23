From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nuraft: init at 1.1.2
Date: Fri, 23 Oct 2020 02:57:57 +0000
Message-ID: <101247.c714876428@nixpkgs.nixlore.dev>
In-Reply-To: <101247@nixpkgs.nixlore.dev>
References: <101247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101247#issuecomment-714876428
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wheelsandmetal 

If you are interested in maintain this package, you can add yourself at `maintainers/maintainer-list.nix` and add it to meta.maintainers list, or else just keep the list empty (basically "orphaning" the package).

Also, squash your commits to more meaningful messages. We don't pollut the commit log with small messages as "applying suggested changes" or "fix trailing whitespace". Just the original message "nuraft: init at 1.1.2" suffices.
