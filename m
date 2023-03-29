From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE Plasma: Keyboard does not work with Wayland
Date: Wed, 29 Mar 2023 10:43:21 +0000
Message-ID: <223074.c1488361876@nixpkgs.nixlore.dev>
In-Reply-To: <223074@nixpkgs.nixlore.dev>
References: <223074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223074#issuecomment-1488361876
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Then we're probably looking at an xinput issue. How about if you run `libinput debug-events`?
