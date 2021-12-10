From: "sugar700" <sugar700@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/jitsi-meet: Mitigate CVE-2021-44228
Date: Fri, 10 Dec 2021 10:06:20 +0000
Message-ID: <150021.c990804420@nixpkgs.nixlore.dev>
In-Reply-To: <150021@nixpkgs.nixlore.dev>
References: <150021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150021#issuecomment-990804420
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, good point, I don't think jibri and jicofo actually use Log4j, checked the JARs involved, no trace of Log4j.
