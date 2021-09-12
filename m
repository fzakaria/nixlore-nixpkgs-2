From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libhandy: 1.2.3 -> 1.4.0
Date: Sun, 12 Sep 2021 06:40:20 +0000
Message-ID: <137476.c917569245@nixpkgs.nixlore.dev>
In-Reply-To: <137476@nixpkgs.nixlore.dev>
References: <137476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137476#issuecomment-917569245
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I will test this with #130380 later.

---

https://gitlab.gnome.org/GNOME/libhandy/-/blob/master/NEWS

#### Version 1.4.0

- Translation updates.

#### Version 1.3.90

- HdyAvatar:
  - [Fix giving it the .image style class when needed](https://gitlab.gnome.org/GNOME/libhandy/-/merge_requests/767) - `already in 1.2.3`
- HdyCarousel:
  - [Add the allow-scroll-wheel property](https://gitlab.gnome.org/GNOME/libhandy/-/merge_requests/759).
  - [Fix the child size allocation.](https://gitlab.gnome.org/GNOME/libhandy/-/merge_requests/776)
- HdyPreferencesGroup:
  - [Add the use-markup property.](https://gitlab.gnome.org/GNOME/libhandy/-/merge_requests/779)
- HdySqueezer:
  - [Fix the size allocation, not swapping width and height](https://gitlab.gnome.org/GNOME/libhandy/-/merge_requests/761) - `already in 1.2.3`
- HdyTabBar:
  - [Fix leaking extra drag destination targets](https://gitlab.gnome.org/GNOME/libhandy/-/merge_requests/763) - `already in 1.2.3`
- HdyDeck and HdyLeaflet:
  - [Fix a crash when swiping and empty](https://gitlab.gnome.org/GNOME/libhandy/-/merge_requests/774)  - `already in 1.2.3`
- [**Deprecate HdySwipeGroup and HdyTitleBar.**](https://gitlab.gnome.org/GNOME/libhandy/-/merge_requests/765)
- [Fix translations by setting the translation domain in UI files.](https://gitlab.gnome.org/GNOME/libhandy/-/merge_requests/770)  - `already in 1.2.3`
- Translation updates.
