From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: 6.30.2 -> 6.31.0, signal-desktop-beta: 6.31.0-beta.1 -> 6.32.0-beta.1
Date: Thu, 21 Sep 2023 14:23:18 +0000
Message-ID: <256435.c1729688037@nixpkgs.nixlore.dev>
In-Reply-To: <256435@nixpkgs.nixlore.dev>
References: <256435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256435#issuecomment-1729688037
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW the release notes don't explicitly say so, but I've confirmed that the new -beta uses [electron 25.8.1](https://github.com/signalapp/Signal-Desktop/blob/v6.32.0-beta.1/package.json#L272) which is patched.
