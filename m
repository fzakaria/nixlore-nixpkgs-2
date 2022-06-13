From: "aforemny" <aforemny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] various packages: mark meta.sourceProvenance
Date: Mon, 13 Jun 2022 08:52:36 +0000
Message-ID: <175732.r1003996367@nixpkgs.nixlore.dev>
In-Reply-To: <175732@nixpkgs.nixlore.dev>
References: <175732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175732#pullrequestreview-1003996367
X-GitHub-Login: aforemny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hi @FliegendeWurst, could you please rebase onto 3b6bc4b69ca7eec695291af31d8878071e0e084d and fix the failing evaluation for josm? *After rebasing*, `sourceProvenance` is declared there twice.

Otherwise LGTM! Thanks!
