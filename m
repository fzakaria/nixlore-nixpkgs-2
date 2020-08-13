From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librealsense: refactor to allow use of cuda, and prepare for python integration
Date: Thu, 13 Aug 2020 17:28:39 +0000
Message-ID: <92997.r466983525@nixpkgs.nixlore.dev>
In-Reply-To: <92997@nixpkgs.nixlore.dev>
References: <92997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92997#pullrequestreview-466983525
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

diff LGTM, but only did a quick glance:

```
https://github.com/NixOS/nixpkgs/pull/92997
8 packages built:
librealsense librealsenseWithCuda python27Packages.pyrealsense2 python27Packages.pyrealsense2WithCuda python37Packages.pyrealsense2 python37Packages.pyrealsense2WithCuda python38Packages.pyrealsense2 python38Packages.pyrealsense2WithCuda
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
