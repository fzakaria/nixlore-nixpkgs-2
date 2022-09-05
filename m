From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc: present how to create a vim-plugin overlay
Date: Mon, 05 Sep 2022 11:14:45 +0000
Message-ID: <126633.r1096286827@nixpkgs.nixlore.dev>
In-Reply-To: <126633@nixpkgs.nixlore.dev>
References: <126633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126633#pullrequestreview-1096286827
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This is a great addition, thank you. A few minor comments on presentation, other than that the explanations are very helpful. Please add newlines around markdown code blocks, this increases readability of the source.

A general thing which I would like to see, but would not block on:
Could we establish a more consistent naming of tools? Sometimes it is "Vim" or "Neovim", sometimes it is "vim" or "neovim".

On https://neovim.io they address it as "Vim" and "Neovim", and I think we should stick to that.

I know this is inconsistent in the context and in many areas of the manual, but we can only reasonably improve this one PR at a time.
