From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: flashplayer-32.0.0.453 has disappeared upstream
Date: Tue, 15 Dec 2020 10:14:57 +0000
Message-ID: <106956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106956
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can no longer build `firefox` with Flash support enabled in `nixos-unstable`:

~~~
trying https://fpdownload.adobe.com/get/flashplayer/pdc/32.0.0.453/flash_player_npapi_linux.x86_64.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
curl: (22) The requested URL returned error: 404 
error: cannot download flash_player_npapi_linux.x86_64.tar.gz from any mirror
~~~

---
GitHub: https://github.com/NixOS/nixpkgs/issues/106956
