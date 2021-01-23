From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reaper: mark audio backend libs as optional, add missing plugin libs
Date: Sat, 23 Jan 2021 12:06:21 +0000
Message-ID: <110582.c765922610@nixpkgs.nixlore.dev>
In-Reply-To: <110582@nixpkgs.nixlore.dev>
References: <110582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110582#issuecomment-765922610
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The JACK and PulseAudio audio backends are optional. This change allows users to enable or disable support for them.

Is there a compelling reason to disable them? Options which serve no real benefit should be avoided.
