From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: enable io cost and io latency block group controller
Date: Fri, 31 Jul 2020 09:34:26 +0000
Message-ID: <93430.c667031152@nixpkgs.nixlore.dev>
In-Reply-To: <93430@nixpkgs.nixlore.dev>
References: <93430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93430#issuecomment-667031152
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm largely ignorant of what this means. Whats the benefit?

If it is used by systemd io is fairer scheduled between different services.
