From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome3.evolution: 3.38.1 -> 3.38.2
Date: Fri, 27 Nov 2020 21:51:19 +0000
Message-ID: <105158.c734997300@nixpkgs.nixlore.dev>
In-Reply-To: <105158@nixpkgs.nixlore.dev>
References: <105158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105158#issuecomment-734997300
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Changes](https://ftp.gnome.org/pub/GNOME/sources/evolution/3.38/evolution-3.38.2.news) look okay:

> Evolution 3.38.2 2020-11-20
> ---------------------------
> 
> Bug Fixes:
> - [I#913](https://gitlab.gnome.org/GNOME/evolution/issues/913) - Switching to plain-text keeps signature's HTML formatting (Milan Crha)
> - [I#1122](https://gitlab.gnome.org/GNOME/evolution/issues/1122) - ENameSelectorEntry: Missing contacts in the lookup (Milan Crha)
> - [I#1133](https://gitlab.gnome.org/GNOME/evolution/issues/1133) - Calendar: Preserver timezone on recurrence instances (Milan Crha)
> - [I#1139](https://gitlab.gnome.org/GNOME/evolution/issues/1139) - backup-restore: Fails to find source registry's D-Bus service name (Milan Crha)
> - [I#1140](https://gitlab.gnome.org/GNOME/evolution/issues/1140) - Calendar: Offer calendar mail address as organizer (Milan Crha)
> - [I#1148](https://gitlab.gnome.org/GNOME/evolution/issues/1148) - Send account override does not work with post to a mailing list (Milan Crha)
> - [I#1156](https://gitlab.gnome.org/GNOME/evolution/issues/1156) - Composer: HTML email signature not stripped (Milan Crha)
> - [I#1158](https://gitlab.gnome.org/GNOME/evolution/issues/1158) - Composer: Disable spellcheck of quoted text (Milan Crha)
> - [I#1160](https://gitlab.gnome.org/GNOME/evolution/issues/1160) - itip-view: Default 'Inherit reminder' option to be checked (Milan Crha)
> - [I#1170](https://gitlab.gnome.org/GNOME/evolution/issues/1170) - EWebDAVBrowser: The home sets not always expanded (Milan Crha)
> - [I#1171](https://gitlab.gnome.org/GNOME/evolution/issues/1171) - Cannot copy text/click links in read-only events (Milan Crha)
> - [I#1175](https://gitlab.gnome.org/GNOME/evolution/issues/1175) - composer-attribution-language doesn't take effect for C locale (Milan Crha)
> - [I#1197](https://gitlab.gnome.org/GNOME/evolution/issues/1197) - Composer: BACKSPACE key on empty line simulates DEL key (Milan Crha)
> - [I#1204](https://gitlab.gnome.org/GNOME/evolution/issues/1204) - Composer: Remove signature hints on message send (Milan Crha)
> - [I#1206](https://gitlab.gnome.org/GNOME/evolution/issues/1206) - Mail: Preserve TABs in plain text body preview (Milan Crha)
> - [I#1207](https://gitlab.gnome.org/GNOME/evolution/issues/1207) - Composer: Magic-links can reposition caret to incorrect place (Milan Crha)
> - [I#1213](https://gitlab.gnome.org/GNOME/evolution/issues/1213) - EFileRequest: URL-decode path of the file before using it (Milan Crha)
> - [I#1214](https://gitlab.gnome.org/GNOME/evolution/issues/1214) - Composer: Block format change from UL/OL can split BODY (Milan Crha)
> - [I#1230](https://gitlab.gnome.org/GNOME/evolution/issues/1230) - mail-autoconfig: Set 15s timeout for autoconfig lookup (Milan Crha)
> - [M!68](https://gitlab.gnome.org/GNOME/evolution/merge_requests/68) - mail-notification: Select new message when notification is clicked (Ryan Hendrickson)
> - [M!71](https://gitlab.gnome.org/GNOME/evolution/merge_requests/71) - flatpak: Allow to build a flatpak with a different build directory (Corentin Noël)
> 
> Miscellaneous:
> - Reuse existing mail session when generating import preview (Milan Crha)
> - Fix two memory leaks related to data import (Milan Crha)
> - e-convert.js: Missing line breaks with nested paragraphs (Milan Crha)
> - ECompEditor: Extract plain email address from backend property (Milan Crha)
> - Mail: Disable 'Export to PDF' on drag & drop (Milan Crha)
> - ECompEditor: Add easy way to open URLs in the Location field (Milan Crha)
> - Calendar: Linkify URL and Location in import component preview (Milan Crha)
> - Adapt html editor tests after "[I#1158](https://gitlab.gnome.org/GNOME/evolution/issues/1158) - Composer: Disable spellcheck of quoted text" (Milan Crha)
> - html-editor: Update unit tests after change for [I#1204](https://gitlab.gnome.org/GNOME/evolution/issues/1204) (Milan Crha)
> - help: Fix broken xpointer namespaces (Andre Klapper)
> - help: Fix broken xinclude for license in footer (Andre Klapper)
> 
> Translations:
> - Charles Monzat (fr)
> - Dušan Kazik (sk)
> - Carmen Bianca BAKKER (eo)
> - Christian Kirbach (de)
> - Selyan Slimane AMIRI (kab)
> - Andika Triwidada (id)
>
