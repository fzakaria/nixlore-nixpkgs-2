From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] enlightenment.efl: enable wayland client support
Date: Sun, 11 Oct 2020 11:59:30 +0000
Message-ID: <99556.c706694262@nixpkgs.nixlore.dev>
In-Reply-To: <99556@nixpkgs.nixlore.dev>
References: <99556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99556#issuecomment-706694262
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@worldofpeace , thank you for reviewing and merging this PR.

> I'm half expecting some sort of change in the nixos module?

Do you mean changes in the nixos module related to wayland?

This PR does not enable running the Enlightenment DE on wayland yet. It just enables running EFL applications (like terminology) on any DE on wayland, like sway.
