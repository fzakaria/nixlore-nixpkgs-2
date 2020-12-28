From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xfce.mousepad: 0.4.2 -> 0.5.1
Date: Mon, 28 Dec 2020 15:06:49 +0000
Message-ID: <107779.r559182099@nixpkgs.nixlore.dev>
In-Reply-To: <107779@nixpkgs.nixlore.dev>
References: <107779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107779#pullrequestreview-559182099
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

```
$  /nix/store/a919qjcs9jk6gq7755r43hqrqmr33gs2-mousepad-0.5.1/bin/mousepad

(mousepad:23769): GLib-GIO-CRITICAL **: 16:06:02.351: g_settings_schema_list_keys: assertion 'schema != NULL' failed

(mousepad:23769): GLib-GIO-CRITICAL **: 16:06:02.351: g_settings_schema_list_children: assertion 'schema != NULL' failed
zsh: segmentation fault (core dumped)  /nix/store/a919qjcs9jk6gq7755r43hqrqmr33gs2-mousepad-0.5.1/bin/mousepad
```
