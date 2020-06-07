From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chromium: add rtc_use_pipewire
Date: Sun, 07 Jun 2020 19:10:01 +0000
Message-ID: <89565.c640265142@nixpkgs.nixlore.dev>
In-Reply-To: <89565@nixpkgs.nixlore.dev>
References: <89565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89565#issuecomment-640265142
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, brainfart here, sorry. If chromium is trying to dlopen libpipewire02, it should be exactly as you wrote.
