From: "mogorman" <mogorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: home-assistant won't start
Date: Mon, 17 Apr 2023 19:03:57 +0000
Message-ID: <129425.c1511932719@nixpkgs.nixlore.dev>
In-Reply-To: <129425@nixpkgs.nixlore.dev>
References: <129425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129425#issuecomment-1511932719
X-GitHub-Login: mogorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```Apr 17 14:49:13 random hass[656596]: 2023-04-17 14:49:13.862 ERROR (SyncWorker_1) [homeassistant.util.package] Unable to install package pyotp==2.8.0: /nix/store/fdqpyj613dr0v1l1lrzqhzay7sk4xg87-python3-3.10.10/bin/python3.10: No module named pip
Apr 17 14:49:13 random hass[656596]: 2023-04-17 14:49:13.916 ERROR (SyncWorker_1) [homeassistant.util.package] Unable to install package pyotp==2.8.0: /nix/store/fdqpyj613dr0v1l1lrzqhzay7sk4xg87-python3-3.10.10/bin/python3.10: No module named pip
Apr 17 14:49:13 random hass[656596]: 2023-04-17 14:49:13.968 ERROR (SyncWorker_1) [homeassistant.util.package] Unable to install package pyotp==2.8.0: /nix/store/fdqpyj613dr0v1l1lrzqhzay7sk4xg87-python3-3.10.10/bin/python3.10: No module named pip
Apr 17 14:49:14 random hass[656596]: 2023-04-17 14:49:14.069 ERROR (SyncWorker_1) [homeassistant.util.package] Unable to install package PyQRCode==1.2.1: /nix/store/fdqpyj613dr0v1l1lrzqhzay7sk4xg87-python3-3.10.10/bin/python3.10: No module named pip
Apr 17 14:49:14 random hass[656596]: 2023-04-17 14:49:14.124 ERROR (SyncWorker_1) [homeassistant.util.package] Unable to install package PyQRCode==1.2.1: /nix/store/fdqpyj613dr0v1l1lrzqhzay7sk4xg87-python3-3.10.10/bin/python3.10: No module named pip
Apr 17 14:49:14 random hass[656596]: 2023-04-17 14:49:14.180 ERROR (SyncWorker_1) [homeassistant.util.package] Unable to install package PyQRCode==1.2.1: /nix/store/fdqpyj613dr0v1l1lrzqhzay7sk4xg87-python3-3.10.10/bin/python3.10: No module named pip
Apr 17 14:49:14 random hass[656596]: 2023-04-17 14:49:14.181 ERROR (MainThread) [homeassistant.bootstrap] Home Assistant core failed to initialize. Further initialization aborted
Apr 17 14:49:14 random hass[656596]: 2023-04-17 14:49:14.181 WARNING (MainThread) [homeassistant.bootstrap] Unable to set up core integrations. Activating safe mode
Apr 17 14:49:14 random hass[656596]: 2023-04-17 14:49:14.185 ERROR (MainThread) [homeassistant.bootstrap] Home Assistant core failed to initialize. Further initialization aborted



``` is the error I get with similar code
