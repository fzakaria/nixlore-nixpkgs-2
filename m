From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/make-options-doc: skip re-escaping literal expressions
Date: Sun, 08 Jan 2023 13:05:21 +0000
Message-ID: <209501.c1374831942@nixpkgs.nixlore.dev>
In-Reply-To: <209501@nixpkgs.nixlore.dev>
References: <209501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209501#issuecomment-1374831942
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> cc @ncfavier because I have no idea whether this impacts search.nixos.org.

Nope, we don't use the MD/AD generators, only optionsJSON.
