From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] electron: remove eol releases
Date: Fri, 18 Nov 2022 17:00:22 +0000
Message-ID: <201768.c1320286749@nixpkgs.nixlore.dev>
In-Reply-To: <201768@nixpkgs.nixlore.dev>
References: <201768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201768#issuecomment-1320286749
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> They're definitely insecure though. Most of these talk to the web and use known-insecure versions of electron.

And that's why they are marked as such (insecure) and one needs to override the setting to install them.
