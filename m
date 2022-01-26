From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildDotnetModule: use setup hooks
Date: Wed, 26 Jan 2022 17:07:11 +0000
Message-ID: <155257.r863843531@nixpkgs.nixlore.dev>
In-Reply-To: <155257@nixpkgs.nixlore.dev>
References: <155257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155257#pullrequestreview-863843531
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

gave it a quick glance, and looks like idiomatic setuphook usage

```
https://github.com/NixOS/nixpkgs/pull/155257

15 packages built:
ArchiSteamFarm alttpr-opentracker baget btcpayserver depotdownloader discordchatexporter-cli jackett nbxplorer netcoredbg opentabletdriver osu-lazer pinta python-language-server ryujinx wasabibackend
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
