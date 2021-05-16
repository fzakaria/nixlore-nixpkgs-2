From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pyqt4: 4.12 -> 4.12.3
Date: Sun, 16 May 2021 18:17:28 +0000
Message-ID: <123263.r660455208@nixpkgs.nixlore.dev>
In-Reply-To: <123263@nixpkgs.nixlore.dev>
References: <123263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123263#pullrequestreview-660455208
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/123263

10 packages marked as broken and skipped:
gnuradio3_7 gnuradio3_7Packages.ais gnuradio3_7Packages.gnuradio gnuradio3_7Packages.gsm gnuradio3_7Packages.limesdr gnuradio3_7Packages.nacl gnuradio3_7Packages.osmosdr gnuradio3_7Packages.rds hplipWithPlugin_3_16_11 hplip_3_16_11

2 packages failed to build:
appleseed seexpr

3 packages built:
flatcam python38Packages.pyqt4 python39Packages.pyqt4
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
