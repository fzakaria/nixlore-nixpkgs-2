From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencc: 1.1.2 -> 1.1.3
Date: Fri, 10 Dec 2021 06:29:37 +0000
Message-ID: <149697.r828498646@nixpkgs.nixlore.dev>
In-Reply-To: <149697@nixpkgs.nixlore.dev>
References: <149697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149697#pullrequestreview-828498646
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 149697` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  9 packages built:

- brise
- fcitx-engines.rime
- fcitx5-chinese-addons
- fcitx5-rime
- goldendict
- ibus-engines.rime
- librime
- opencc
- rime-data

~~好耶~~ Change looks good to me
```
* 修復部分頭文件不能單獨使用的問題（#550）。
* 修復引入系統pybind11的方法（#566）。
* 支持Node.js 16（#597）。
* 支持Python 3.9（#603）。
* 修正轉換錯誤。
* 若干其他小修復。
```
![屏幕截图 2021-12-10 14 25 00](https://user-images.githubusercontent.com/20080233/145527472-cd5a0a37-555c-423c-ae12-fbad475c394e.png)

Reviewed-by: bobby285271 <bobby285271@users.noreply.github.com>
