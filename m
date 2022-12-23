From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make fetchFromGitHub & friends overridable
Date: Fri, 23 Dec 2022 20:24:29 +0000
Message-ID: <158968.c1364317720@nixpkgs.nixlore.dev>
In-Reply-To: <158968@nixpkgs.nixlore.dev>
References: <158968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158968#issuecomment-1364317720
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(The fetcher itself wouldn't have an `overrideAttrs` since it's not a derivation.)
