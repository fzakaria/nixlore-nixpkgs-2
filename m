From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools.buildLayeredImage: support fromImage
Date: Fri, 12 Mar 2021 19:28:13 +0000
Message-ID: <115857.r611087245@nixpkgs.nixlore.dev>
In-Reply-To: <115857@nixpkgs.nixlore.dev>
References: <115857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115857#pullrequestreview-611087245
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Let's get rid of the intermediate object in the nix store, otherwise LGTM.
