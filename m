From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nomad: fix multi-plugin-dir path
Date: Tue, 15 Mar 2022 14:33:16 +0000
Message-ID: <147670.r910308569@nixpkgs.nixlore.dev>
In-Reply-To: <147670@nixpkgs.nixlore.dev>
References: <147670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147670#pullrequestreview-910308569
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Breaking changes should be mentioned in the release notes. Also please import `mkRemovedOptionModule` for the removed option.

>  (Module updates) Added a release notes entry if the change is significant
