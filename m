From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libsForQt5.qtpim: init at unstable-2020-11-02
Date: Fri, 12 May 2023 09:58:07 +0000
Message-ID: <214164.c1545490936@nixpkgs.nixlore.dev>
In-Reply-To: <214164@nixpkgs.nixlore.dev>
References: <214164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214164#issuecomment-1545490936
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Been using this in Lomiri for several months, so it's more or less ready. With the move to the rest of the Qt5 modules we could maybe throw away abunch of patches that only fix tests since we don't really run them for Qt modules (sad), but I don't have time for it right now and it shouldn't hurt to keep them.
