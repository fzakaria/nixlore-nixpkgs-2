From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.meshtastic: add setuptools
Date: Sun, 26 Feb 2023 12:55:04 +0000
Message-ID: <218432.c1445354518@nixpkgs.nixlore.dev>
In-Reply-To: <218432@nixpkgs.nixlore.dev>
References: <218432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218432#issuecomment-1445354518
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 218432` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- python310Packages.meshtastic
- python311Packages.meshtastic
```bash
...ew/pr-218432]$ ./results/python310Packages.meshtastic/bin/meshtastic 
usage: meshtastic [-h] [--configure CONFIGURE] [--export-config] [--port PORT] [--host HOST] [--seriallog SERIALLOG] [--info] [--get-canned-message] [--get-ringtone] [--nodes] [--qr] [--get GET] [--set SET SET] [--seturl SETURL]
                  [--ch-index CH_INDEX] [--ch-add CH_ADD] [--ch-del] [--ch-enable] [--ch-disable] [--ch-set CH_SET CH_SET] [--ch-vlongslow] [--ch-longslow] [--ch-longfast] [--ch-medslow] [--ch-medfast] [--ch-shortslow] [--ch-shortfast]
                  [--set-owner SET_OWNER] [--set-canned-message SET_CANNED_MESSAGE] [--set-ringtone SET_RINGTONE] [--set-owner-short SET_OWNER_SHORT] [--set-ham SET_HAM] [--dest DEST] [--sendtext SENDTEXT] [--sendping]
                  [--traceroute TRACEROUTE] [--reboot] [--reboot-ota] [--shutdown] [--device-metadata] [--begin-edit] [--commit-edit] [--factory-reset] [--reset-nodedb] [--reply] [--gpio-wrb GPIO_WRB GPIO_WRB] [--gpio-rd GPIO_RD]
                  [--gpio-watch GPIO_WATCH] [--no-time] [--setalt SETALT] [--setlat SETLAT] [--setlon SETLON] [--pos-fields [POS_FIELDS ...]] [--debug] [--test] [--ble BLE] [--noproto] [--tunnel] [--subnet TUNNEL_NET] [--version]
                  [--support]

options:
[...]
