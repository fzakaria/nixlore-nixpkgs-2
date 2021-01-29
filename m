From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evolution-data-server: 3.38.2 -> 3.38.3
Date: Fri, 29 Jan 2021 19:32:34 +0000
Message-ID: <111181.r579559339@nixpkgs.nixlore.dev>
In-Reply-To: <111181@nixpkgs.nixlore.dev>
References: <111181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111181#pullrequestreview-579559339
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

[Changes](https://ftp.gnome.org/pub/GNOME/sources/evolution-data-server/3.38/evolution-data-server-3.38.3.news) look okay:

> Evolution-Data-Server 3.38.3 2021-01-08
> ---------------------------------------
>
> Bug Fixes:
> 	- [I#277](https://gitlab.gnome.org/GNOME/evolution-data-server/issues/277) - Reminders: Preselect a reminder in the notification window (Milan Crha)
> 	- [I#286](https://gitlab.gnome.org/GNOME/evolution-data-server/issues/286) - Skip collection account refresh when parts disabled (Milan Crha)
>
> Miscellaneous:
> 	- e-categories: Show migration runtime warning only if the file exists (Milan Crha)
> 	- DataCalView: Created objects could be notified twice (Milan Crha)
> 	- EReminderWatcher: Add detailed debug prints about the scheduled reminders (Milan Crha)
> 	- EReminderWatcher: Catch a race condition when creating a calendar view (Milan Crha)
> 	- alarm-notify: Provide application reference in canberra calls (Milan Crha)
> 	- CamelMimeFilterToHTML: Change how empty  is recognized (Milan Crha)
> 	- Addressbook:file backend: Prevent percent letter in photo filename (Milan Crha)
>
> Translations:
> 	Juliano de Souza Camargo (pt)
> 	Hugo Carvalho (pt)
> 	Jordi Mas (ca)
>

Reviewed-by: jtojnar <jtojnar@users.noreply.github.com>
