From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt6: init at 6.3.0
Date: Fri, 29 Apr 2022 23:46:04 +0000
Message-ID: <169296.c1113864347@nixpkgs.nixlore.dev>
In-Reply-To: <169296@nixpkgs.nixlore.dev>
References: <169296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169296#issuecomment-1113864347
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The people developing PyQt, apparently. This library (and PyQt-builder) is used by ~100 packages, including qutebrowser, matplotlib and poppler. This alone should justify qmake support.

This is surprising to hear for me. But I would not consider this as a blocker for this pr as both it and those downstream projects do not list qt6 as a hard requirement for now, or do they?
