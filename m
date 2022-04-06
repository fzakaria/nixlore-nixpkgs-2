From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RFP: Video DownloadHelper Companion App (vdhcoapp)
Date: Wed, 06 Apr 2022 01:26:30 +0000
Message-ID: <112046.c1089624078@nixpkgs.nixlore.dev>
In-Reply-To: <112046@nixpkgs.nixlore.dev>
References: <112046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112046#issuecomment-1089624078
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> To wrap it up - silly me forgot that I need to rerun the post install command every time (browsers?) update. Now works both on Chromium and Firefox.

@Shawn8901 posted a way for Firefox through Home-Manager to set the VDHCoApp manifests through the system installation. [Check here ](https://github.com/WolfangAukang/nur-packages/issues/9#issuecomment-1089072988).

With that, I'm seriously considering sending a PR to Nixpkgs, just need to check and format the code properly.
