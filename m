From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Create a directory-category for terminal emulators
Date: Wed, 28 Oct 2020 20:13:18 +0000
Message-ID: <101894.c718181806@nixpkgs.nixlore.dev>
In-Reply-To: <101894@nixpkgs.nixlore.dev>
References: <101894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101894#issuecomment-718181806
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@berbiche you said in a sense they are all grouped in a contiguous place?

Well, it is a bit controversial. The "ordered all-packages.nix" was lost a long time ago.

It can certainly be done, but I am being more conservative here: I just get all references to terminal emulators and moved them.
