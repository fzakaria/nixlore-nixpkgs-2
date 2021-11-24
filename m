From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Pantheon updates 2021-11-24
Date: Wed, 24 Nov 2021 13:34:03 +0000
Message-ID: <147256.c977883494@nixpkgs.nixlore.dev>
In-Reply-To: <147256@nixpkgs.nixlore.dev>
References: <147256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147256#issuecomment-977883494
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following content is machine generated and may contain invalid information.

---

#### pantheon.wingpanel-applications-menu: 2.9.1 -> 2.10.1
- [Release on GitHub](https://github.com/elementary/applications-menu/releases/tag/2.10.1)
- [Compare changes on GitHub](https://github.com/elementary/applications-menu/compare/2.9.1...2.10.1)

###### Comment

LGTM

###### To inspect upstream changes
- [x] [`Avoid using a MainLoop in Switchboard Plugin (#513)`](https://github.com/elementary/applications-menu/commit/5f3a20cd1868f17cca94b33731470e2cd13c2a03)
- [x] [`Update applications-menu.appdata.xml.in`](https://github.com/elementary/applications-menu/commit/8ece767a1fe75c95628d45211bc424b23bf58574)
- [x] [`Add Files bookmarks to search (#514)`](https://github.com/elementary/applications-menu/commit/71accf07fda91c2c84f213f1e6f630e8b95b7145)
- [x] [`Update applications-menu.appdata.xml.in`](https://github.com/elementary/applications-menu/commit/15b19fef64a0457a91ad8df1622fbf42ff132997)
- [x] [`Bookmarks Plugin: Get default file browser name (#517)`](https://github.com/elementary/applications-menu/commit/32c977866baa93dea6e2e84598d3ef375c5e617e)
- [x] [`Release 2.10.0 (#515)`](https://github.com/elementary/applications-menu/commit/61bc824b5f4477e580a52e8035d0b8142e3df10f)
- [x] [`switchboard-plugin: Re-add a GLib.MainLoop (#521)`](https://github.com/elementary/applications-menu/commit/669b289e0841917bfad88e221942e1c48edf4035)
- [x] [`Release 2.10.1 (#522)`](https://github.com/elementary/applications-menu/commit/d3fb6b098863de754f171c13fc7e79d8bafc2413)

---

#### pantheon.gala: 6.2.1 -> 6.3.0
- [Release on GitHub](https://github.com/elementary/gala/releases/tag/6.3.0)
- [Compare changes on GitHub](https://github.com/elementary/gala/compare/6.2.1...6.3.0)

###### Comment

LGTM

###### To inspect upstream changes
- [x] [`Add systemd units (#1256)`](https://github.com/elementary/gala/commit/d425959aa2b9b9ac7ef622f601f3de1ca8ee768a)
- [x] [`autostarts: set hidden under systemd (#1255)`](https://github.com/elementary/gala/commit/bd362ec0c89bd72c5afca3f8313ee70d7ee25357)
- [x] [`Fix gala-x11.service timeout`](https://github.com/elementary/gala/commit/cc8692ab2766d3fde42ebf8eaadeab3f5b3c45f7)
- [x] [`multitasking: Don't use smooth scroll events to handle mouse wheel (#1266)`](https://github.com/elementary/gala/commit/d2dcfdefdf97c1b49654179a7acd01ebfe017308)
- [x] [`Update gala.appdata.xml.in`](https://github.com/elementary/gala/commit/0c89e7c8e151665fb7e380457f0155e3757a92fd)
- [x] [`multitasking: Enable bump animation for mouse scroll (#1270)`](https://github.com/elementary/gala/commit/a682b59ae623092e7a1a81461b9c8edc91152563)
- [x] [`Bring "Catts" in-tree (#1234)`](https://github.com/elementary/gala/commit/52cbc3cc7b1e566d718fcfd527fb99176a1d829f)
- [x] [`Update gala.appdata.xml.in`](https://github.com/elementary/gala/commit/df1afe1d53fd4f1f624c5bd5b3db9d0cab868eda)
- [x] [`multitasking: Show nudge animation only on the primary display (#1275)`](https://github.com/elementary/gala/commit/2fbe184042cf3c0ed1964a24d122b1a9931473ec)
- [x] [`open WindowSwitcher on current monitor`](https://github.com/elementary/gala/commit/4eeaca579b308db9b77332f8f2446c038d209fd7)
- [x] [`WindowManager: handle empty action keys (#1290)`](https://github.com/elementary/gala/commit/72869e0e34e2a62d6c90c99ce822c0dd2685773c)
- [x] [`Handle signal to close Gala gracefully on Mutter 3.41`](https://github.com/elementary/gala/commit/9d6f980d19d9f59a359fe7c6eac867c10d67491e)
- [x] [`IconGroupContainer: add null check to get_next_sibling`](https://github.com/elementary/gala/commit/e5523a2afb138b257ee3ba293c351a9deed6be9e)
- [x] [`MultitaskingView: don't set custom easing mode`](https://github.com/elementary/gala/commit/65da8f77678fb77cdf2e8e4c7df4625dec0aca5f)
- [x] [`WindowManager: dim parents of modals (#1285)`](https://github.com/elementary/gala/commit/de1b897bab3e4aa96a79e409c1e09ebbff9c8915)
- [x] [`Tooltip: null check text_actor before removing (#1293)`](https://github.com/elementary/gala/commit/ebfa8ea45d6da7ad76a23c47a1f3f6aaba014b5b)
- [x] [`Remove DockThemeManager (#1294)`](https://github.com/elementary/gala/commit/336332f4e703ce6362693056c4c176407119726d)
- [x] [`WindowManager: explicitly dim and undim (#1298)`](https://github.com/elementary/gala/commit/e1bd8bc3063d91da2d0b46682d1549cb6d2fdc72)
- [x] [`WindowManager: dialogs fall down (#1297)`](https://github.com/elementary/gala/commit/1e3a7c171aa49622d0b743007ebcf4d2518dfa93)
- [x] [`Tooltip: get text color from style context (#1295)`](https://github.com/elementary/gala/commit/869aa70cfeb1db0396e7e5813b170ec7f80aec02)
- [x] [`build: add systemduserunitdir option`](https://github.com/elementary/gala/commit/78a5f881ba329ea28ade0c3c91fe18521135877a)
- [x] [`WindowClone: Include spread in bounding box`](https://github.com/elementary/gala/commit/c544da13648f7e3b594270cd72152303117260b7)
- [x] [`Update gala.appdata.xml.in`](https://github.com/elementary/gala/commit/5db27711dcd647d868777c640149747c65b05715)
- [x] [`Update src/Widgets/WindowClone.vala`](https://github.com/elementary/gala/commit/9d416f6b266983a15fb553f0ede7735bd2412d9d)
- [x] [`WindowManager: don't type check when undim (#1304)`](https://github.com/elementary/gala/commit/6b65615de458b51d5fb8863e01dff5595827316b)
- [x] [`Fix various typos (#1310)`](https://github.com/elementary/gala/commit/faac78782c32f056e01c664c8b83ee41b4d97e00)
- [x] [`Release 6.3.0 (#1276)`](https://github.com/elementary/gala/commit/7fb2bef718dc29591f419a66a2027cc14626ad4c)

---

#### pantheon.elementary-code: 6.0.1 -> 6.1.0
- [Release on GitHub](https://github.com/elementary/code/releases/tag/6.1.0)
- [Compare changes on GitHub](https://github.com/elementary/code/compare/6.0.1...6.1.0)

###### Comment

LGTM

###### To inspect upstream changes
- [x] [`Add aarch64 architecture support to flatpak builds (#1106)`](https://github.com/elementary/code/commit/61776d6ddebc6e488f35545fe94a3340cdee46d5)
- [x] [`Document: Object style, fix parameter typo (#1110)`](https://github.com/elementary/code/commit/53b5ed64d6129d184eaf816a16d893d41738e1db)
- [x] [`Document: fix non-construct file set`](https://github.com/elementary/code/commit/aaea296de992abf7d1931e21a2beefdfedbb8d39)
- [x] [`Change setting to Visible whitespace. (#1109)`](https://github.com/elementary/code/commit/efde221803390276dbe1ce4981b6552c8f04d027)
- [x] [`Distinguish projects with same folder name (#1112)`](https://github.com/elementary/code/commit/1404628b830acc17d477e8b1be3592fb0341187a)
- [x] [`Updated the libvala dependency version in Readme (#1115)`](https://github.com/elementary/code/commit/f9e34b5d33adb6a040aec230f45c38809f7a0348)
- [x] [`Removing toggling of terminal button visibility (#806)`](https://github.com/elementary/code/commit/cd8435ac7792e337e20b1d9fac31c4715f782b02)
- [x] [`Make search results easier to see by scrolling a little bit more (#1121)`](https://github.com/elementary/code/commit/6778f502e81638382cdb28c4d76e30386aa76e33)
- [x] [`Fix terminal hotkeys not captured and affect the document (#1122)`](https://github.com/elementary/code/commit/fcbd15a357b0148e417223f040a4db6876bc288b)
- [x] [`FileView.vala: Fix indentation and namespace (#1120)`](https://github.com/elementary/code/commit/a4e0c2dc28dc3e73d5ff8900fa8d49ffd7d6a696)
- [x] [`Application: force use portals (#1119)`](https://github.com/elementary/code/commit/46364d1588426c6f0340f93d06e04b53e8e2ec44)
- [x] [`GlobalSearchDialog: set active_window as transient parent (#1128)`](https://github.com/elementary/code/commit/632b0c827dfaf2a14e89038486976f0e58365d97)
- [x] [`Fix various typos (#1133)`](https://github.com/elementary/code/commit/16d771627b6e04407a6779cc4cc70258e85192c9)
- [x] [`Update io.elementary.code.appdata.xml.in`](https://github.com/elementary/code/commit/440e0409f9b991466aa97f3d156af064fb1c1e78)
- [x] [`Document: set filechooser dialog as transient for main window (#1135)`](https://github.com/elementary/code/commit/a4083ab5aa1f49d74e7fee786ad6f53bf5f2f524)
- [x] [`Release 6.1.0 (#1131)`](https://github.com/elementary/code/commit/4a111ecbdc3060b36ef6ffb23510a0f0b52129be)
