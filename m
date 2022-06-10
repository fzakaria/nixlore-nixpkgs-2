From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Integrated webcam not being detected with nixOS 22.05
Date: Fri, 10 Jun 2022 16:18:00 +0000
Message-ID: <177121.c1152527382@nixpkgs.nixlore.dev>
In-Reply-To: <177121@nixpkgs.nixlore.dev>
References: <177121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177121#issuecomment-1152527382
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use `lsusb` to get the ID of the device and then use the search engine of your choosing to see how the general Linux support for the cam is. E.g., [this](https://linux-hardware.org/?view=computers&type=Notebook&vendor=ASUSTek+Computer&model=ASUS+TUF+Gaming+A15+FA506QM_FA506QM) could help.
