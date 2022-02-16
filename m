From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] gnome.gedit: 40.1 -> 41.0
Date: Wed, 16 Feb 2022 08:23:22 +0000
Message-ID: <160290.r884117459@nixpkgs.nixlore.dev>
In-Reply-To: <160290@nixpkgs.nixlore.dev>
References: <160290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160290#pullrequestreview-884117459
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

(https://ftp.gnome.org/pub/GNOME/sources/gedit/41/gedit-41.alpha.news)

News in 41.alpha, 2021-07-17
----------------------------
* **Replace use of Tepl and AMTK**
* Use sourceview4 in the snap build
* Enable OpenLink plugin by default
* Warn when trying to open a big file and allow to cancel
* Port open-selector to GDateTime
* Allow disabling gspell and python options
* Fix parsing of font-family strgins when they contain whitespace
* Translation updates.


(https://ftp.gnome.org/pub/GNOME/sources/gedit/41/gedit-41.news)

News in 41, 2022-02-14
----------------------------
* Fix some crashes, one when opening files, another when
  deleting the open folder with the file browser plugin active
* Fix buttons in the color scheme selector dialog
* Build fixes
* Improve symbolic icon coloring
* Improve Save As behavior when saving error infobar is showing
* Translation updates
* Note that gnome-text-editor will be GNOME's recommended text
  editor beginning with the GNOME 42 release next month

Reviewed-by: jtojnar <jtojnar@users.noreply.github.com>
