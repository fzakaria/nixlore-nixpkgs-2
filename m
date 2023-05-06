From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Some files of selenium python module are not packaged
Date: Sat, 06 May 2023 13:33:11 +0000
Message-ID: <230232.c1537143494@nixpkgs.nixlore.dev>
In-Reply-To: <230232@nixpkgs.nixlore.dev>
References: <230232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230232#issuecomment-1537143494
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Upstream copied `webdriver_prefs.json` into `webdriver/firefox/`
> [SeleniumHQ/selenium@`deceb80`/py/BUILD.bazel#L91-L95](https://github.com/SeleniumHQ/selenium/blob/deceb80a74102eae1ffc56b83c4cf963ba3c0e39/py/BUILD.bazel#L91-L95)

That all wouldn't be a problem if upstream wouldn't be using a distro hostile build system like bazel.
