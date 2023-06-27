From: "jhol" <jhol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Vim plugins
Date: Tue, 27 Jun 2023 18:24:18 +0000
Message-ID: <240130.c1610014338@nixpkgs.nixlore.dev>
In-Reply-To: <240130@nixpkgs.nixlore.dev>
References: <240130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240130#issuecomment-1610014338
X-GitHub-Login: jhol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> just a quick note that this might run into merge conflicts with #240038
> 
> also you have 2 `vimPlugins: update` commit, would be nice to rebase them into 1 commit

Happy to rebase/regenerate on top of https://github.com/NixOS/nixpkgs/pull/240038. The reason for having two update commits was to separate background updates from the updates associated with my commits. Though I'm happy to redo it with a single update if this is more conventional.
