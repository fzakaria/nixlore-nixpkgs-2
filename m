From: "andrevmatos" <andrevmatos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] plasma5: 5.22.0 -> 5.23.1
Date: Sun, 17 Oct 2021 23:24:02 +0000
Message-ID: <139657.c945215533@nixpkgs.nixlore.dev>
In-Reply-To: <139657@nixpkgs.nixlore.dev>
References: <139657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139657#issuecomment-945215533
X-GitHub-Login: andrevmatos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This version with kf5.87 has the same bug I saw in #141670: clock is not shown, and clicking on its space shows calendar with some mock values and non-interpolated format strings:
![Screenshot_20211017_202218](https://user-images.githubusercontent.com/587021/137648763-3b34daaa-edab-461a-8f8c-2fa7c1f5e386.png)
