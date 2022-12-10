From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] youtube-music: 0.17.0 -> 0.18.0
Date: Sat, 10 Dec 2022 08:35:45 +0000
Message-ID: <205418.c1345185758@nixpkgs.nixlore.dev>
In-Reply-To: <205418@nixpkgs.nixlore.dev>
References: <205418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205418#issuecomment-1345185758
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nixpkgs-review on `x86_64-linux`:

```
Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/205418

1 package built:
youtube-music
```

The resulting binary could be opened and used to play the intros of some random songs and allowed navigation within. Seems to be functional.

Activating/deactivating of plugins seem to have no effect other than seeing corresponding log lines on application start, this behaviour is reproducible with the prev. version.
