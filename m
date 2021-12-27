From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libmtp 1.1.19 upgrade breaks GVFS mounting (MTP, Android Devices, etc)
Date: Mon, 27 Dec 2021 19:54:21 +0000
Message-ID: <145824.c1001719552@nixpkgs.nixlore.dev>
In-Reply-To: <145824@nixpkgs.nixlore.dev>
References: <145824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145824#issuecomment-1001719552
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar It seems to have successfully fixed my test, https://github.com/NixOS/nixpkgs/pull/146084. After rebasing this test on master where the fix is merged.
