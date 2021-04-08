From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] foxotron: init at 2021-03-12
Date: Thu, 08 Apr 2021 13:03:12 +0000
Message-ID: <118807.c815806546@nixpkgs.nixlore.dev>
In-Reply-To: <118807@nixpkgs.nixlore.dev>
References: <118807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118807#issuecomment-815806546
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed building on Darwin but binary fails to launch for me, marking as broken on Darwin.

```
Open STUB
[GLFW] Version String: 3.4.0 Cocoa NSGL EGL OSMesa
NSGL: Failed to find a suitable pixel format
[GLFW] Window creation failed
Renderer::Open failed
```
