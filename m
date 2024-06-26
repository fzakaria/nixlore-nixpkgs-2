From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apple_sdks: init with 11.1, 11.3, 12.1, 12.3, 13.1, and 13.3
Date: Wed, 26 Jun 2024 10:07:29 +0000
Message-ID: <229210.c2191312353@nixpkgs.nixlore.dev>
In-Reply-To: <229210@nixpkgs.nixlore.dev>
References: <229210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229210#issuecomment-2191312353
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The zed-editor package will require the 12.3 SDKs to fix darwin because of [ScreenCaptureKit](https://developer.apple.com/documentation/screencapturekit/). I'll open a draft PR for the zed-editor fixes this week, if there's any way I can help please let me know. 😄
