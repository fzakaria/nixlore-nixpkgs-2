From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencv: 4.5.4 -> 4.6.0
Date: Thu, 22 Sep 2022 23:31:35 +0000
Message-ID: <192233.c1255657446@nixpkgs.nixlore.dev>
In-Reply-To: <192233@nixpkgs.nixlore.dev>
References: <192233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192233#issuecomment-1255657446
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! Seems like I have to update opencv3 as well, since the patch is shared between the two packages (but the new version of the patch also applies to opencv3 when it is updated to the latest fix release).
This also fixes the caffe package.
