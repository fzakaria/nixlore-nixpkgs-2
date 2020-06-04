From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rustracer: fails on nixos-unstable
Date: Thu, 04 Jun 2020 22:18:49 +0000
Message-ID: <89481.c639147967@nixpkgs.nixlore.dev>
In-Reply-To: <89481@nixpkgs.nixlore.dev>
References: <89481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89481#issuecomment-639147967
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is that some dependencies seem to require certain nightly versions we don't have in our package set. I'll hopefully have time to investigate soon.
