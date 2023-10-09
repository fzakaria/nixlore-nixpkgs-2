From: "gvolpe" <gvolpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazecor: init at 1.3.6
Date: Mon, 09 Oct 2023 13:21:12 +0000
Message-ID: <254264.c1753003634@nixpkgs.nixlore.dev>
In-Reply-To: <254264@nixpkgs.nixlore.dev>
References: <254264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254264#issuecomment-1753003634
X-GitHub-Login: gvolpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@amesgen does this work for you on NixOS? I'm just trying it out and get this error:

```console
Electron's autoUpdater does not support the 'linux' platform
CHECKING BACKUP FOLDER VALUE /home/gvolpe/Dygma/Backups
[4302:1009/151524.287338:ERROR:object_proxy.cc(590)] Failed to call method: org.freedesktop.portal.Settings.Read: object_path= /org/freedesktop/portal/desktop: org.freedesktop.DBus.Error.ServiceUnknown: The name org.freedesktop.portal.Desktop was not provided by any .service files
```

Not sure if this is relevant or not, but the Update Firmware option just gives me a blank screen and it seems stuck there. Also, I can't access the configured layers on my Defy either...
