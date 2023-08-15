From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update tree-sitter grammars
Date: Tue, 15 Aug 2023 01:51:45 +0000
Message-ID: <242138.c1678316509@nixpkgs.nixlore.dev>
In-Reply-To: <242138@nixpkgs.nixlore.dev>
References: <242138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242138#issuecomment-1678316509
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This isn't merged because this introduces some manual updates that might get overwritten by the update script the next time it is updated, and there doesn't seem to be a consensus on whether this PR or #244696 is preferred

Also what seems like the original motivation of the update (nvim-treesitter errors) should be resolved now, I wonder if a regular tree-sitter grammar update would be sufficient for your use case? @jasonjckn
