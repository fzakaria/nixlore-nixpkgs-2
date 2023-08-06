From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmux: add extraConfigBeforePlugins
Date: Sun, 06 Aug 2023 02:01:41 +0000
Message-ID: <222515.c1666676957@nixpkgs.nixlore.dev>
In-Reply-To: <222515@nixpkgs.nixlore.dev>
References: <222515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222515#issuecomment-1666676957
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I've changed this so it just adds a new option called `extraConfigBeforePlugins`, and rebased on master.

Should be fine to land now that there are no backwards-incompatible changes.
