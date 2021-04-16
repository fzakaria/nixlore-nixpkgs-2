From: "Melkor333" <Melkor333@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 99: imagemagick-6.9.11-60: 79 advisories [9.8]
Date: Fri, 16 Apr 2021 17:58:23 +0000
Message-ID: <113454.c821360624@nixpkgs.nixlore.dev>
In-Reply-To: <113454@nixpkgs.nixlore.dev>
References: <113454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113454#issuecomment-821360624
X-GitHub-Login: Melkor333
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

| CVE Number | Refs | Fixed Version |
| -------------- | --- | --- |
| [CVE-2017-1000445](https://nvd.nist.gov/vuln/detail/CVE-2017-1000445) |  https://github.com/ImageMagick/ImageMagick6/commit/839a14e43d0c88db7b3fffe8aa4ec57d80c93623 | 6.9.9-15
| [CVE-2018-6405](https://nvd.nist.gov/vuln/detail/CVE-2018-6405) | https://github.com/ImageMagick/ImageMagick6/commit/fb0a464122e0d8a1e1e31f6cd6d3f4d085fa8fb0 | 6.9.9-35
| [CVE-2018-16323](https://nvd.nist.gov/vuln/detail/CVE-2018-16323) | https://github.com/ImageMagick/ImageMagick6/commit/57565dace66d550042522e203f522da711d551a6 | 6.9.10-9
| [CVE-2018-16749](https://nvd.nist.gov/vuln/detail/CVE-2018-16749) | https://github.com/ImageMagick/ImageMagick6/commit/1007b98f8795ad4bea6bc5f68a32d83e982fdae4 | 6.9.9-42
| [CVE-2018-16750](https://nvd.nist.gov/vuln/detail/CVE-2018-16750) | https://github.com/ImageMagick/ImageMagick6/commit/359331c61193138ce2b85331df25235b81499cfc | 6.9.9-42
| [CVE-2018-20467](https://nvd.nist.gov/vuln/detail/CVE-2018-20467) | https://github.com/ImageMagick/ImageMagick6/commit/4dd53a3f790147aaf18b2dd4d15f2a19f9432d3f | 6.9.10-16
| [CVE-2019-10714](https://nvd.nist.gov/vuln/detail/CVE-2019-10714) | https://github.com/ImageMagick/ImageMagick6/commit/aa6a769bd85f6750c26e53e53dcd8a2678745501 | 6.9.10-32
| [CVE-2019-13137](https://nvd.nist.gov/vuln/detail/CVE-2019-13137) | https://github.com/ImageMagick/ImageMagick6/commit/7d11230060fa9c8f67e53c85224daf6648805c7b | 6.9.10-50 
| [CVE-2019-18853](https://nvd.nist.gov/vuln/detail/CVE-2019-18853) | https://security-tracker.debian.org/tracker/CVE-2019-18853 | Apparently not affected (starting at 7.x, exact introduction unknown)
| [CVE-2020-27752](https://nvd.nist.gov/vuln/detail/CVE-2020-27752) | https://github.com/ImageMagick/ImageMagick6/commit/e16a98540228f707a718dd09ac0b8cacd2a25d49 | 6.9.11-47
| [CVE-2015-8896](https://nvd.nist.gov/vuln/detail/CVE-2015-8896) |  https://github.com/ImageMagick/ImageMagick6/commit/ba4d1312cababe6ca3ba39f25ae4ccb03e525830 (Apparently fixing more than just this CVE) | 6.9.4-0
| [CVE-2016-7799](https://nvd.nist.gov/vuln/detail/CVE-2016-7799) | https://github.com/ImageMagick/ImageMagick6/commit/00a80395a4cd17a6f420238bf9d936d3d9b65a8a | 6.9.6-0
| [CVE-2016-9559](https://nvd.nist.gov/vuln/detail/CVE-2016-9559) | https://github.com/ImageMagick/ImageMagick6/commit/1c795ce9fe1d6feac8bc36c2e6c5ba7110b671b1 | 6.9.6-5
| [CVE-2016-10060](https://nvd.nist.gov/vuln/detail/CVE-2016-10060) | https://github.com/ImageMagick/ImageMagick6/commit/30b93fc5dd1b1dfd8f2496321a190cb65551af34 (at least a partial fix) | seems fixed in 6.9.4-1 some code seems not existent in 6.x
| [CVE-2016-10061](https://nvd.nist.gov/vuln/detail/CVE-2016-10061) | https://github.com/ImageMagick/ImageMagick6/commit/1be809ae06f2fcb094836960edb707f81422e964 | 6.9.4-8
