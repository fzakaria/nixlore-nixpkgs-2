From: "lennartmueh" <lennartmueh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mpdscribble: Listenbrainz implementation actually not supported
Date: Sun, 10 Sep 2023 10:18:28 +0000
Message-ID: <254365.c1712774509@nixpkgs.nixlore.dev>
In-Reply-To: <254365@nixpkgs.nixlore.dev>
References: <254365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/254365#issuecomment-1712774509
X-GitHub-Login: lennartmueh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wow, thanks a lot for the fast help! This is very much appreciated.

```bash
mpdscribble[96369]: 2023-09-10T12:15:35+0200 [listenbrainz] OK
```

Using the User token from [the profile page of listenbrainz](https://listenbrainz.org/profile/) solved it.

I'd open a PR improving documentation for Listenbrainz in the module soon.
