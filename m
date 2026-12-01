Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796127350;
	b=vnSEb8J5xATIyu8HHfN04EyrnZgobAGIXgCdxG/gWxE8ZbeXmIEQkpY3BNWsES3EsHL5
	 W5DXQb2KLPV1LqEoPlyz0kK+RAegM1UajMhtAY4HT5YCJmE7xrNSUjw3NRSsCLOuXfAH6
	 UbsrgjnG8W4WdHvOQbWX0Q59kWogb6x4HsAvSdqxHtr4IlF3nN49kV5zHtKBLW7F1U4ux
	 fy2jPAA81fbY8aox7d53GMOfsREd1W+lRwRrBqZ+VV7ubb2Y72gZZ5sHtxKuNVCrqmuoM
	 upLtN157n+JlcU2nF/Dw9BJglalr+wOOI2Etixw9S1b3X4ZfuoEc8E1/0bL6y+hrlJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796127350;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:Message-ID:
	 References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=+Ywgh09XDY+weyIlcZzZWwfgdlUIhQeIr+NYnJFLvJg=;
	b=nzV0d3WBMnysufP/zXOWQhoEBzYN9u/U4/8tbIyVDiS/c548Nf8Df/Yk8KRsAeZFPoVM
	 wovTYj+SO8USwjnUMNYoNwQpF6PDtflnIe1VpgqvyW01AJI4Wju64+KzEUdgYQSe4RilZ
	 uKEhY7aZ4U1+HWeb5LilD6V5/ErHOw1GD6Jl1PJ3kOxTQvckJuIfc28jfrchC19Jc5K4R
	 PymAJOXi2Q4U8tPSTAengb8kJ1iCgxhpvmhGgfC9bTQCPuT8ZWafzm+A4ZY/rflYzduK0
	 WvbrvbrivPrEDhCe2Iq8umAiB5i4IsTUkt+QXCgPFr7MWZIT4SshUcPVvfwE8aZZAnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=RcUaqZoT;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6421606A320;
	Tue,  1 Dec 2026 12:15:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6421606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=RcUaqZoT
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6B1CEvYV2031887, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796127297; bh=+Ywgh09XDY+weyIlcZzZWwfgdlUIhQeIr+NYnJFLvJg=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=RcUaqZoT1UMCB2UKV8MupZYxXiZu70oDxZ0zGQF8fZ3iGT9ZtfK5ieyG5KCM4CNdM
	 /WbEbLNT7m0fFyA/m73U+abMtqNMHBbx6hVOuL4CYwuUh6X6Fr0oJT4zWs+rk9s8K9
	 Nf+3l4SEbxGKDoHpKqzoNBArAegydGHJDXyroWJ73IqhS7hwjjtDSzYeIM7aEdhBBe
	 jJsHT+Iovi8OCSBCDaLjcLpReBcaq/CiYJlFuQwem+S/WbRJvwXgGHhOi0xgqaWq3a
	 F6JKt/5OhL2ngTTagNwHLf1U4RZluv+AFQGuC/zGVdERThi5hUW5dF8O3FMPoAXf1r
	 Be184yny5fbNA==
Received: from mail.realtek.com (rtkexhmbs03.realtek.com.tw[10.21.1.53])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6B1CEvYV2031887
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Tue, 1 Dec 2026 20:14:57 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS03.realtek.com.tw (10.21.1.53) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 1 Dec 2026 20:14:56 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef%10]) with mapi id
 15.02.2562.056; Tue, 1 Dec 2026 20:14:56 +0800
From: Chih Kai Hsu <hsu.chih.kai@realtek.com>
To: "netdev-bot+sashiko@kernel.org" <netdev-bot+sashiko@kernel.org>
CC: "davem@davemloft.net" <davem@davemloft.net>, "kuba@kernel.org"
	<kuba@kernel.org>, "netdev@vger.kernel.org" <netdev@vger.kernel.org>,
	nic_swsd <nic_swsd@realtek.com>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "linux-usb@vger.kernel.org"
	<linux-usb@vger.kernel.org>, "edumazet@google.com" <edumazet@google.com>,
	"bjorn@mork.no" <bjorn@mork.no>, "pabeni@redhat.com" <pabeni@redhat.com>,
	"andrew+netdev@lunn.ch" <andrew+netdev@lunn.ch>, "mail@birger-koblitz.de"
	<mail@birger-koblitz.de>
Subject: RE: [PATCH net-next v10 08/12] r8152: split RTL_VER_17 into QFN68 and
 QFN100 package variants
Thread-Topic: [PATCH net-next v10 08/12] r8152: split RTL_VER_17 into QFN68
 and QFN100 package variants
Thread-Index: AQHdgJRv2l31rPsGPE2GuqrSFtBDmLdHOAIAgADgMcA=
Date: Tue, 1 Dec 2026 12:14:56 +0000
Message-ID: <f3359c643cb245acadae6af46af3ac7b@realtek.com>
References: <20261130063123.2408-9-nic_swsd@realtek.com>
 <179610756648.3146.1576349652810734708@kernel.org>
In-Reply-To: <179610756648.3146.1576349652810734708@kernel.org>
Accept-Language: zh-TW, en-US
Content-Language: zh-TW
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

PiBUaGFuayB5b3UgZm9yIHlvdXIgY29udHJpYnV0aW9uISBTYXNoaWtvIEFJIHJldmlldyBmb3Vu
ZCAxIHBvdGVudGlhbA0KPiBpc3N1ZShzKSB0byBjb25zaWRlci4NCj4gDQo+IENyaXRpY2FsOiAw
IMK3IEhpZ2g6IDAgwrcgTWVkaXVtOiAxIMK3IExvdzogMA0KPiANCj4gSWYgeW91IGJlbGlldmUg
bm9uZSBvZiB0aGUgaXNzdWVzIGFyZSBsZWdpdGltYXRlLCBwbGVhc2UgcmVwbHkgdG8gZWFjaCBp
c3N1ZSBvZg0KPiBNZWRpdW0gc2V2ZXJpdHkgb3IgaGlnaGVyIGFuZCBleHBsYWluIHdoeSB0aGUg
QUkgaXMgd3JvbmcuDQo+IElmIGFueSBvZiB0aGVtIGFyZSBsZWdpdGltYXRlIGFuZCB5b3UgcGxh
biB0byByZXNwaW4sIHBsZWFzZSBsZXQgcGF0Y2h3b3JrIGtub3cNCj4gYnkgaW5jbHVkaW5nICJw
dy1ib3Q6IGNyIiBhcyBhIHNlcGFyYXRlIGxpbmUgYXQgdGhlIGVuZCBvZiB5b3VyIHJlcGx5IChv
bmUgc3VjaA0KPiByZXBseSBwZXIgc2VyaWVzIGlzIGVub3VnaCkuDQo+IA0KPiAtIFtNZWRpdW1d
IFRoaXMgcGF0Y2ggc2lsZW50bHkgY2hhbmdlcyB3aGljaCBmaXJtd2FyZSBldmVyeSBleGlzdGlu
Zw0KPiAgIFFGTjEwMCBSVEw4MTU5IHVzZXIgbG9hZHMsIGFuZCB0aGUgY29tbWl0IG1lc3NhZ2Ug
ZG9lcyBub3QgZXhwbGFpbiB0aGXigKYNCj4gDQo+IC0tDQo+IA0KPiByODE1Mjogc3BsaXQgUlRM
X1ZFUl8xNyBpbnRvIFFGTjY4IGFuZCBRRk4xMDAgcGFja2FnZSB2YXJpYW50cw0KPiANCj4gVGhp
cyBzcGxpdHMgUlRMX1ZFUl8xNyBpbnRvIFJUTF9WRVJfMTdfUUZONjggYW5kIFJUTF9WRVJfMTdf
UUZOMTAwLg0KPiBUaGUgcGFja2FnZSBpcyBkZXRlY3RlZCBieSByZWFkaW5nIFBMQV9QS0dfREVU
IGluIF9fcnRsX2dldF9od192ZXIoKSwgYW5kDQo+IHBhcnRzIHRoYXQgY2Fubm90IGJlIGlkZW50
aWZpZWQgYXJlIHJlamVjdGVkLiBJdCBhbHNvIHNlbGVjdHMgYSBuZXcgcnRsODE1OS0yLmZ3DQo+
IGltYWdlIGZvciBRRk4xMDAgYW5kIGFkZHMgYSBRRk42OC1vbmx5IHUycGh5IGJhY2t1cC1yZXN0
b3JlIHdyaXRlIGluDQo+IHI4MTU3X2luaXQoKS4NCj4gDQo+ID4gZGlmZiAtLWdpdCBhL2RyaXZl
cnMvbmV0L3VzYi9yODE1Mi5jIGIvZHJpdmVycy9uZXQvdXNiL3I4MTUyLmMgaW5kZXgNCj4gPiAz
ZTE2ZDBmODMyYmMzLi4xMDNkODQzMGRhNDI0IDEwMDY0NA0KPiA+IC0tLSBhL2RyaXZlcnMvbmV0
L3VzYi9yODE1Mi5jDQo+ID4gKysrIGIvZHJpdmVycy9uZXQvdXNiL3I4MTUyLmMNCj4gDQo+IFsg
Li4uIF0NCj4gDQo+ID4gQEAgLTEwMjIzLDkgKzEwMjUzLDEyIEBAIHN0YXRpYyBpbnQgcnRsX2Z3
X2luaXQoc3RydWN0IHI4MTUyICp0cCkNCj4gPiAgICAgICBjYXNlIFJUTF9WRVJfMTY6DQo+ID4g
ICAgICAgICAgICAgICBydGxfZnctPmZ3X25hbWUgICAgICAgICA9IEZJUk1XQVJFXzgxNTdfMTsN
Cj4gPiAgICAgICAgICAgICAgIGJyZWFrOw0KPiA+IC0gICAgIGNhc2UgUlRMX1ZFUl8xNzoNCj4g
PiArICAgICBjYXNlIFJUTF9WRVJfMTdfUUZONjg6DQo+ID4gICAgICAgICAgICAgICBydGxfZnct
PmZ3X25hbWUgICAgICAgICA9IEZJUk1XQVJFXzgxNTlfMTsNCj4gPiAgICAgICAgICAgICAgIGJy
ZWFrOw0KPiA+ICsgICAgIGNhc2UgUlRMX1ZFUl8xN19RRk4xMDA6DQo+ID4gKyAgICAgICAgICAg
ICBydGxfZnctPmZ3X25hbWUgICAgICAgICA9IEZJUk1XQVJFXzgxNTlfMjsNCj4gPiArICAgICAg
ICAgICAgIGJyZWFrOw0KPiA+ICAgICAgIGRlZmF1bHQ6DQo+ID4gICAgICAgICAgICAgICBicmVh
azsNCj4gPiAgICAgICB9DQo+IA0KPiBbU2V2ZXJpdHk6IE1lZGl1bV0NCj4gVGhpcyBjaGFuZ2Vz
IHRoZSBmaXJtd2FyZSB0aGF0IGV4aXN0aW5nIFFGTjEwMCBSVEw4MTU5IHVzZXJzIGxvYWQuIEJl
Zm9yZSB0aGlzDQo+IHBhdGNoIGV2ZXJ5IDB4MjAyMCBjaGlwIGJlY2FtZSBSVExfVkVSXzE3LCBz
byBRRk4xMDAgcGFydHMgbG9hZGVkDQo+IHJ0bDgxNTktMS5mdy4gQWZ0ZXIgaXQsIFFGTjEwMCBy
ZXF1ZXN0cyBydGw4MTU5LTIuZncsIGFuZCBub3RoaW5nIGZhbGxzIGJhY2sgdG8NCj4gcnRsODE1
OS0xLmZ3Lg0KPiANCj4gVGhlIGNvbW1pdCBtZXNzYWdlIG9ubHkgc2F5czoNCj4gDQo+ICAgICBR
Rk4xMDAgdXNlcyBhIGRpZmZlcmVudCBmaXJtd2FyZSBpbWFnZSBmcm9tIFFGTjY4LCBzbyBydGxf
ZndfaW5pdCgpDQo+ICAgICBzZWxlY3RzIHJ0bDgxNTktMi5mdyBmb3IgaXQgYW5kIGtlZXBzIHJ0
bDgxNTktMS5mdyBmb3IgUUZONjguDQo+IA0KPiBSVEw4MTU5IGZpcm13YXJlIGxvYWRpbmcgaGFz
IGJlZW4gaW4gdGhlIHRyZWUgc2luY2UgY29tbWl0IGE1MWUxNzFlMTc2Yw0KPiAoInI4MTUyOiBB
ZGQgZmlybXdhcmUgdXBsb2FkIGNhcGFiaWxpdHkgZm9yIFJUTDgxNTcvUlRMODE1OSIpLiBSZWxl
YXNlZA0KPiBrZXJuZWxzIGhhdmUgdGhlcmVmb3JlIGJlZW4gYXBwbHlpbmcgcnRsODE1OS0xLmZ3
IHRvIFFGTjEwMCBwYXJ0cy4NCj4gDQo+IFdhcyB0aGF0IGhhcm1mdWwgb24gUUZOMTAwPyBJZiBz
bywgdGhpcyBwYXRjaCBmaXhlcyBhIHVzZXItdmlzaWJsZSBidWcuDQo+IFNob3VsZCB0aGUgY29t
bWl0IG1lc3NhZ2UgdGhlbiBkZXNjcmliZSB0aGUgc3ltcHRvbSBhbmQgY2FycnkgYSBGaXhlczoN
Cj4gdGFnPw0KPiANCj4gVGhpcyBhbHNvIGFkZHMgYSBkZXBlbmRlbmN5IG9uIGEgbmV3IGxpbnV4
LWZpcm13YXJlIGJsb2IuIElmIHRoZSBibG9iIGlzIG1pc3NpbmcsDQo+IHJ0bDgxNTJfcmVxdWVz
dF9maXJtd2FyZSgpIG9ubHkgd2FybnM6DQo+IA0KPiAgICAgICAgIGlmIChyYykgew0KPiAgICAg
ICAgICAgICAgICAgcnRsX2Z3LT5mdyA9IEVSUl9QVFIocmMpOw0KPiANCj4gICAgICAgICAgICAg
ICAgIGRldl93YXJuKCZ0cC0+aW50Zi0+ZGV2LA0KPiAgICAgICAgICAgICAgICAgICAgICAgICAg
InVuYWJsZSB0byBsb2FkIGZpcm13YXJlIHBhdGNoICVzICglbGQpXG4iLA0KPiAgICAgICAgICAg
ICAgICAgICAgICAgICAgcnRsX2Z3LT5md19uYW1lLCByYyk7DQo+ICAgICAgICAgfQ0KPiANCj4g
Q29tbWl0IGE1MWUxNzFlMTc2YyBzYXlzIHRoZSBSVEw4MTU5IG5lZWRzIGl0cyBQSFkgZmlybXdh
cmUgdG8gd29yayBhdA0KPiBzcGVlZHMgYWJvdmUgNUdCaXQuIEEgUUZOMTAwIHVzZXIgd2hvIHVw
Z3JhZGVzIHRoZSBrZXJuZWwgd2l0aG91dA0KPiBydGw4MTU5LTIuZncgaW5zdGFsbGVkIGdvZXMg
ZnJvbSBoYXZpbmcgYSBQSFkgZmlybXdhcmUgcGF0Y2ggdG8gaGF2aW5nIG5vbmUsDQo+IGFuZCBv
bmx5IHNlZXMgYSB3YXJuaW5nIGluIHRoZSBsb2cuIENhbiB0aGF0IGRyb3AgbGlua3MgYWJvdmUg
NUcgb24gUUZOMTAwPw0KPiANCj4gQ291bGQgdGhlIGNvbW1pdCBtZXNzYWdlIG1lbnRpb24gdGhl
IG5ldyBydGw4MTU5LTIuZncgcmVxdWlyZW1lbnQgYW5kDQo+IHdoZXRoZXIgaXQgaXMgYWxyZWFk
eSBpbiBsaW51eC1maXJtd2FyZT8gSWYgcnRsODE1OS0xLmZ3IHdhcyBub3QgaGFybWZ1bCBvbg0K
PiBRRk4xMDAsIHdvdWxkIGEgZmFsbGJhY2sgdG8gaXQgYmUgd29ydGggYWRkaW5nIHdoZW4gcnRs
ODE1OS0yLmZ3IGNhbm5vdCBiZQ0KPiBsb2FkZWQ/DQoNClRoZSBRRk42OCBpbWFnZSBoYXMgbm90
IGJlZW4gdmFsaWRhdGVkIG9uIFFGTjEwMC4gVGhlcmUgaXMgbm8gZmFsbGJhY2sNCnRvIGl0LiBJ
ZiBydGw4MTU5LTIuZncgY2Fubm90IGJlIGxvYWRlZCwgdGhlIGRyaXZlciB3YXJucyBhbmQgY29u
dGludWVzDQp3aXRob3V0IFBIWSBmaXJtd2FyZSwgYXMgZm9yIGFueSBvdGhlciBtaXNzaW5nIGlt
YWdlLg0KDQo+IA0KPiBbIC4uLiBdDQo+IA0KPiAtLQ0KPiBTYXNoaWtvIEFJIHJldmlldyDCtw0K
PiBodHRwczovL25ldGRldi1haS5ib3RzLmxpbnV4LmRldi9zYXNoaWtvLyMvcGF0Y2hzZXQvMjAy
NjExMzAwNjMxMjMuMjQwOC0xLQ0KPiBuaWNfc3dzZCU0MHJlYWx0ZWsuY29tDQoNCkJlc3QgUmVn
YXJkcywNCkNoaWgtS2FpDQo=
