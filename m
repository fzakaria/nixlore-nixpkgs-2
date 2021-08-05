From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcamera: init at 1.0.0
Date: Thu, 05 Aug 2021 14:57:20 +0000
Message-ID: <129387.c893527076@nixpkgs.nixlore.dev>
In-Reply-To: <129387@nixpkgs.nixlore.dev>
References: <129387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129387#issuecomment-893527076
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any update on this?

Also please update to a more recent commit, there was a compatibility-breaking change somewhat recently that will prevent pipewire from building with an old libcamera starting from 0.3.33: https://gitlab.freedesktop.org/pipewire/pipewire/-/issues/1435
