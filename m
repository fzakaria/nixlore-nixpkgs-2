From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yaml-language-server: Fails to start due to missing `prettier` dependency
Date: Wed, 09 Dec 2020 18:57:22 +0000
Message-ID: <106449.r548509265@nixpkgs.nixlore.dev>
In-Reply-To: <106449@nixpkgs.nixlore.dev>
References: <106449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106449#pullrequestreview-548509265
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change will overwritten the next time we generate the file via the update script.
