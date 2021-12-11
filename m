From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Pantheon updates 2021-12-11
Date: Sat, 11 Dec 2021 12:12:19 +0000
Message-ID: <150233.c991620922@nixpkgs.nixlore.dev>
In-Reply-To: <150233@nixpkgs.nixlore.dev>
References: <150233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150233#issuecomment-991620922
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following content is machine generated and may contain invalid information.

---

#### pantheon.appcenter: 3.9.0 -> 3.9.1
- [Release on GitHub](https://github.com/elementary/appcenter/releases/tag/3.9.1)
- [Compare changes on GitHub](https://github.com/elementary/appcenter/compare/3.9.0...3.9.1)

###### Comment

Skipped, no dependency change.

###### To inspect upstream changes
- [x] [`Update io.elementary.appcenter.appdata.xml.in`](https://github.com/elementary/appcenter/commit/317edef1e01cabe59de4a5acdb6e7eeb5c5f93b7)
- [x] [`SearchView: Link to Flathub search where possible (#1780)`](https://github.com/elementary/appcenter/commit/cf0b681c1972f0791b5b5b6fdde56c0ed985e288)
- [x] [`Update io.elementary.appcenter.appdata.xml.in`](https://github.com/elementary/appcenter/commit/7eb954e5abb0b87164ca886f429f3723495d60e7)
- [x] [`Core: Pass the ChangeInformation object around instead of its callback (#1783)`](https://github.com/elementary/appcenter/commit/79a5487d9e379e777e91851324c5ec176ca35584)
- [x] [`Avoid multiple circular references (#1778)`](https://github.com/elementary/appcenter/commit/7c6f505e2789eb792bea3b03e305a864b2cf3fff)
- [x] [`Update io.elementary.appcenter.appdata.xml.in`](https://github.com/elementary/appcenter/commit/66d5742310dfd68287f8fa4aa7fdac33ffe459f4)
- [x] [`Release 3.9.1 (#1785)`](https://github.com/elementary/appcenter/commit/38085adc77a972f22a7051d147be71dddca03e8f)

---

#### pantheon.wingpanel-indicator-notifications: 6.0.2 -> 6.0.3
- [Release on GitHub](https://github.com/elementary/wingpanel-indicator-notifications/releases/tag/6.0.3)
- [Compare changes on GitHub](https://github.com/elementary/wingpanel-indicator-notifications/compare/6.0.2...6.0.3)

###### Comment

LGTM.

###### To inspect upstream changes
- [x] [`NotificationsMonitor: Handle null body in message_filter (#229)`](https://github.com/elementary/wingpanel-indicator-notifications/commit/1a0eb4bfaed74b7430a96399512e2846a8098fc4)
- [x] [`Update notifications.appdata.xml.in`](https://github.com/elementary/wingpanel-indicator-notifications/commit/e221d1619e844335bf486a47be2fb23cf4dc582b)
- [x] [`Release 6.0.3 (#233)`](https://github.com/elementary/wingpanel-indicator-notifications/commit/d168f4b7622235cdaaad2918ba786247e52d30cc)

---

#### pantheon.wingpanel-indicator-datetime: 2.3.1 -> 2.4.0
- [Release on GitHub](https://github.com/elementary/wingpanel-indicator-datetime/releases/tag/2.4.0)
- [Compare changes on GitHub](https://github.com/elementary/wingpanel-indicator-datetime/compare/2.3.1...2.4.0)

###### Comment

Display tasks in wingpanel works. elementary-tasks already added to `environment.systemPackages`

![2021-12-11 20-47-54 的屏幕截图](https://user-images.githubusercontent.com/20080233/145677046-424fef10-a9e9-499e-8a5f-6d2a4bfd84c6.png)

###### To inspect upstream changes
- [x] [`Reset position and relative position after rebuilding carousel (#284)`](https://github.com/elementary/wingpanel-indicator-datetime/commit/9b0bed98e09dfdad62f43a95d956d2f53d824e65)
- [x] [`Update datetime.appdata.xml.in`](https://github.com/elementary/wingpanel-indicator-datetime/commit/c392d88bdb500d098812354466ca87a9c5e835d0)
- [x] [`Display tasks in Wingpanel (#252)`](https://github.com/elementary/wingpanel-indicator-datetime/commit/e53b46e14de99abc3ff863c3e0bbcd12b63a7ead)
- [x] [`Indicator: launch Tasks when clicking rows (#292)`](https://github.com/elementary/wingpanel-indicator-datetime/commit/b10b982e36f371abfc16ab82e1820e90d8137c4a)
- [x] [`ComponentRow: Add "due by" for tasks (#291)`](https://github.com/elementary/wingpanel-indicator-datetime/commit/fd49a9605abada654faee3640041503934b7dd7b)
- [x] [`Update POTFILES`](https://github.com/elementary/wingpanel-indicator-datetime/commit/b24b3b1c97377595e013515ad1b039cd4b607a39)
- [x] [`Free libical cache before exiting the application (#287)`](https://github.com/elementary/wingpanel-indicator-datetime/commit/f26b7b2bbbd8f2b458aa50821d1c26bfc7291809)
- [x] [`Indicator: open Calendar on middle-click (#294)`](https://github.com/elementary/wingpanel-indicator-datetime/commit/1b8fa36c5a451de2cdad82db07bf569ffe1b8822)
- [x] [`Update datetime.appdata.xml.in`](https://github.com/elementary/wingpanel-indicator-datetime/commit/5ed63a94287ce557b111731cc65a882e2505f331)
- [x] [`meson: require granite >= 6.0.0 (#296)`](https://github.com/elementary/wingpanel-indicator-datetime/commit/383729686d9f054e01cecbd65214d9abda710e13)
- [x] [`Release 2.4.0 (#288)`](https://github.com/elementary/wingpanel-indicator-datetime/commit/57aa1a572498779507d2ba80e705b4644f92bc4e)

---

#### pantheon.wingpanel-applications-menu: 2.10.1 -> 2.10.2
- [Release on GitHub](https://github.com/elementary/applications-menu/releases/tag/2.10.2)
- [Compare changes on GitHub](https://github.com/elementary/applications-menu/compare/2.10.1...2.10.2)

###### Comment

Searching "text size" returns expected result.

###### To inspect upstream changes
- [x] [`switchboard-plugin: match full path in search (#523)`](https://github.com/elementary/applications-menu/commit/211646e557505c89257857695af0a34639586dee)
- [x] [`Release 2.10.2 (#526)`](https://github.com/elementary/applications-menu/commit/483ab700549707a50d51a45a4d515904bd475e45)
