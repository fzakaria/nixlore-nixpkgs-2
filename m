From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nextcloud-client: 3.5.4 -> 3.6.0
Date: Thu, 08 Sep 2022 07:35:53 +0000
Message-ID: <190155.c1240341411@nixpkgs.nixlore.dev>
In-Reply-To: <190155@nixpkgs.nixlore.dev>
References: <190155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190155#issuecomment-1240341411
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this workaround still required?
```
    # See also: https://bugreports.qt.io/browse/QTBUG-85967
    "--set QML_DISABLE_DISK_CACHE 1"
```
The mentioned bug got closed in February 2022
