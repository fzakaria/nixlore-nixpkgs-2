From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] featherpad: 1.0.0 -> 1.0.1
Date: Sat, 30 Oct 2021 01:36:57 +0000
Message-ID: <143662.r793525677@nixpkgs.nixlore.dev>
In-Reply-To: <143662@nixpkgs.nixlore.dev>
References: <143662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143662#pullrequestreview-793525677
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> - Fixed the detection of UTF-16 in special cases.
> - Fixed tab detaching when the window is closed with its last tab.
> - Don't try to restore window position under Wayland.
> - Better inertial scrolling with touchpad and sensitive devices.

Launches and works on x86_64 NixOS.

![屏幕截图 2021-10-30 09 35 32](https://user-images.githubusercontent.com/20080233/139515803-efd76e81-7094-43a2-82b6-8d7517456d9a.png)

Reviewed-by: bobby285271 <bobby285271@users.noreply.github.com>
