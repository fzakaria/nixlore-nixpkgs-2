From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nextcloud warns about being unable to write to its configuration directory.
Date: Fri, 02 Aug 2024 21:53:47 +0000
Message-ID: <194951.c2266189334@nixpkgs.nixlore.dev>
In-Reply-To: <194951@nixpkgs.nixlore.dev>
References: <194951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/194951#issuecomment-2266189334
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you report issues, please give a few more details so that I have a chance to reason about what's wrong in your case.

Why is `config.php` read-only? Or rather, which permissions does it have (and it's parent directories)
Anything interesting in the logs?
Is there anything special about your setup (in terms of filesystems or whatnot)?
And a config to reproduce that would help.
