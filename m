From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-unwrapped: fix drmSupport option
Date: Thu, 10 Mar 2022 12:58:33 +0000
Message-ID: <109133.c1064028669@nixpkgs.nixlore.dev>
In-Reply-To: <109133@nixpkgs.nixlore.dev>
References: <109133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109133#issuecomment-1064028669
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> was squashed and how to reenable DRM if one feels the need to.

Most people don't feel like but they are required to watch something. If you need to recompile firefox just to watch some videos you already paid for and could in the past is a terrible user experience.
Either we compile two variants of firefox or we just remove the option if it didn't work before. If you don't want the DRM stuff don't click yes when firefox prompts you to download it.
