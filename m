From: "bertof" <bertof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] joystickwake: add recommended dep dbus-next
Date: Thu, 09 Feb 2023 16:10:25 +0000
Message-ID: <215349.c1424444539@nixpkgs.nixlore.dev>
In-Reply-To: <215349@nixpkgs.nixlore.dev>
References: <215349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215349#issuecomment-1424444539
X-GitHub-Login: bertof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this change is correct. I've seen the new dbus solution implemented in 0.4 and while it is described as optional by the author it's probably the best if we include that library as dependency.
