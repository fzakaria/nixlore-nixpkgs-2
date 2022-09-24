From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pantheon.elementary-iconbrowser: init at 2.0.0
Date: Sat, 24 Sep 2022 02:48:21 +0000
Message-ID: <192686.c1256840424@nixpkgs.nixlore.dev>
In-Reply-To: <192686@nixpkgs.nixlore.dev>
References: <192686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192686#issuecomment-1256840424
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:confused: I rebased this to both #182618 and nixos-unstable and this is what I saw on start up (without starting to select some items from the sidebar):

https://github.com/elementary/iconbrowser/blob/f86138bea4a3efb3d850539f59807fa3e1045d98/src/IconView.vala#L70

Probably the same thing that happens in e-calendar?

| #182618 | nixos-unstable |
|---|---|
| ![](https://user-images.githubusercontent.com/20080233/192076583-cf0a8c31-97fc-4dd8-a5bd-972197fad052.png) | ![](https://user-images.githubusercontent.com/20080233/192076645-020ec380-11cc-4fc3-96e5-9d7f1e5459c7.png) |
