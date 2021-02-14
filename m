From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_GNOME_3_shutdown_is_delayed_for_2_minutes:_=E2=80=9CA_stop_?= =?utf-8?q?job_is_running_for_User_Manager_for_UID_1000=E2=80=9D?=
Date: Sun, 14 Feb 2021 23:29:21 +0000
Message-ID: <113165.c778860416@nixpkgs.nixlore.dev>
In-Reply-To: <113165@nixpkgs.nixlore.dev>
References: <113165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113165#issuecomment-778860416
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce, indeed very annoying. A workaround can be to reduce the systemd timeout time. I've heard other people report this
