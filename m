From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mixxx: install udev rules for HID controllers
Date: Sat, 11 Jul 2020 04:01:03 +0000
Message-ID: <92854.c656982477@nixpkgs.nixlore.dev>
In-Reply-To: <92854@nixpkgs.nixlore.dev>
References: <92854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92854#issuecomment-656982477
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like they added CMake script, which installs that by default: https://github.com/mixxxdj/mixxx/blob/e0bca241793926e4d57ad9e8c817fd5d7e0e5c54/CMakeLists.txt#L1146-L1151
