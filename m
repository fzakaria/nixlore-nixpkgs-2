From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Configuring airscan (sane) stopped working
Date: Thu, 22 Dec 2022 14:52:21 +0000
Message-ID: <207262.c1362932115@nixpkgs.nixlore.dev>
In-Reply-To: <207262@nixpkgs.nixlore.dev>
References: <207262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207262#issuecomment-1362932115
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since this worked before, doesn't that mean airscan isn't using `$SANE_CONFIG_DIR`, and instead hardcodes `/etc/sane.d`?
