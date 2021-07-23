From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webkitgtk: 2.32.1 -> 2.32.3
Date: Fri, 23 Jul 2021 19:17:48 +0000
Message-ID: <131266.c885853376@nixpkgs.nixlore.dev>
In-Reply-To: <131266@nixpkgs.nixlore.dev>
References: <131266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131266#issuecomment-885853376
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://webkitgtk.org/releases/webkitgtk-2.32.2.tar.xz.news
https://webkitgtk.org/releases/webkitgtk-2.32.3.tar.xz.news

```
What's new in the WebKitGTK 2.32.3 release?
===========================================

  - Properly set the cookies settings after a network process crash.
  - Fix accessibility tree after a cross site navigation with PSON enabled.
  - Ensure WebKitScriptWorld::window-object-cleared signal is always emitted.
  - Fix several crashes and rendering issues.

What's new in the WebKitGTK 2.32.2 release?
===========================================

  - Improve calculation of initial WebKitWebView size.
  - Fix kinetic scrolling on touchpad with async scrolling off.
  - Fix a crash on empty drag operation in X11.
  - Fix rendering on HiDPI /4k screen and scaling.
  - Handle null native surface for for surfaceless rendering.
  - Fix JavaScriptCore crash on 32-bit big endian systems.
  - Fix several crashes and rendering issues.
```

I don't think any of these are of concern.
