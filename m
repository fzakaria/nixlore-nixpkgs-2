From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Icons do not render in GNOME applications
Date: Sun, 03 Apr 2022 05:36:43 +0000
Message-ID: <166750.c1086780672@nixpkgs.nixlore.dev>
In-Reply-To: <166750@nixpkgs.nixlore.dev>
References: <166750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166750#issuecomment-1086780672
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can add `dbus-uuidgen --ensure` to your initscripts to generate machine-id
