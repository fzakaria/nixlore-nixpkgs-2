From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pango: 1.44.7 -> 1.45.3
Date: Sat, 25 Jul 2020 07:30:19 +0000
Message-ID: <91777.c663822815@nixpkgs.nixlore.dev>
In-Reply-To: <91777@nixpkgs.nixlore.dev>
References: <91777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91777#issuecomment-663822815
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rnhmjoj Would you be able to pull in the `"--enable-introspection=yes"` line from https://github.com/NixOS/nixpkgs/pull/93799?

Or, it looks like the darwin build has succeeded, so maybe this could just be merged in?  And then I'll rebase https://github.com/NixOS/nixpkgs/pull/93799 on top of this PR.
