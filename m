From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] evolution-ews: 3.36.5 -> 3.38.3
Date: Sun, 31 Jan 2021 09:23:43 +0000
Message-ID: <104115.r579872933@nixpkgs.nixlore.dev>
In-Reply-To: <104115@nixpkgs.nixlore.dev>
References: <104115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104115#pullrequestreview-579872933
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I tested this on my system and it works as expected

Changelog

```

Evolution-EWS 3.38.1 2020-10-02
-------------------------------

Bug Fixes:
	I#120 - Created public folder not visible after restart (Milan Crha)
	I#123 - Show HTML Description in calendar entries, when available (Milan Crha)
	evo-I#1097 - Provide HTML invitation description, when available (Milan Crha)

Miscellaneous:
	Allow OAuth2 for any server, not only for outlook.office365.com (Milan Crha)

Translations:
	Marek Černocký (cs)

```

Reviewed-by: dasj19 <dasj19@users.noreply.github.com>
