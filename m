From: "Kmeakin" <Kmeakin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Runelite cannot enable GPU plugin (AMD hardware?)
Date: Mon, 24 May 2021 20:52:12 +0000
Message-ID: <123827.c847326463@nixpkgs.nixlore.dev>
In-Reply-To: <123827@nixpkgs.nixlore.dev>
References: <123827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123827#issuecomment-847326463
X-GitHub-Login: Kmeakin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I will look into this - the GPU plugin is broken on my machine as well. In the meantime you can try downloading the AppImage client from https://runelite.net/ and running it with `appimage-run RuneLite.AppImage` which is what I'm doing (though that version doesnt seem to support sound or notifications on my machine :/).
