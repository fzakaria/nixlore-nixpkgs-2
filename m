From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] burpsuite: 2023.1.2 -> 2023.2.4
Date: Tue, 18 Apr 2023 18:19:09 +0000
Message-ID: <223260.c1513609771@nixpkgs.nixlore.dev>
In-Reply-To: <223260@nixpkgs.nixlore.dev>
References: <223260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223260#issuecomment-1513609771
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OpenGL issues might be explaining crashes of the browser but the Java errors seems to happen no matter if I use X11 or Wayland, so it's another issue but it only happens on Non-NixOS OSes, it seems and I didn't figure out a way to fix it nor how I should investigate it further yet.

Edit : my issue is fixed using NixGL
