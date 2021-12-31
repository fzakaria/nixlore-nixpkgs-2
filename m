From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glfw: 3.3.5 -> 3.3.6
Date: Fri, 31 Dec 2021 20:01:12 +0000
Message-ID: <151522.r842297037@nixpkgs.nixlore.dev>
In-Reply-To: <151522@nixpkgs.nixlore.dev>
References: <151522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151522#pullrequestreview-842297037
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/151522

2 packages failed to build:
forge icesl

29 packages built:
MIDIVisualizer blender djv embree embree2 glfw glfw-wayland glslviewer goxel idrisPackages.glfw io libsForQt5.mapbox-gl-native libsForQt5.mapbox-gl-qml libsForQt512.mapbox-gl-native libsForQt512.mapbox-gl-qml libsForQt514.mapbox-gl-native libsForQt514.mapbox-gl-qml luxcorerender pixelnuke pure-maps python38Packages.glfw python39Packages.glfw raylib sdrpp taisei tev tracy vcv-rack vlang
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
