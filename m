Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239231;
	b=F528MX/6Ilam2WWYDgl7yXwOODWMYcMbnNyrxP/2GDQYAppY8ggC19N3ZCgwz3qMYFO8
	 vZAP10uqkuGXmGCSlOzr/DXXb9bj1CtZd1pDVcWfwWJ32x6FMbBcTWqk/JzvSkgmfe7pT
	 xyhC2WvQE6OUOmhQrpgpYCPe2aaHOgHdthQCNLh/B8DoOThdKfWmzfPMq2ufq9IFRn9J5
	 VK08Jhhkcj9uZSFLe46U/PmewbiyZPWcymKxHaDOV2GnIuGu+TG1p8NVASVnTjOLVe7LH
	 A4s+fvlJx2eufbZcVpMdkshp8fQyNiFZJvVZuyUAidmpqxqjQfT+L2icSQzrnvTtqsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239231;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=4Ly8gXjIGf4dTnUKBlak+gmSxIygO3y/v0FI/g6cgMk=;
	b=boeWbsQDWrpqeXNCW6PD9gVJ6GSGzj/RwVgXEU/Dw8seGJSHIpQ1oM9iSamhy8TOg4Yq
	 EbICWuaYgfb7wKVMjzYQx3ET4YvPfqlNura/BrwGHt8kD+Q9npz58gGuaeHybWaTxh8ug
	 Rwpduus/5cxgHkGM82Zu/EQs9eqZw0oJbKXF6SKf5KB3D7yhtbUv4IKJCkVUYqo5tvnsG
	 Ild231UT0fxVZzOSLpSrApXlDQ+gmCrcUa5NHMynIcvquxxlA5ywUYLR3UzPczK5mCvXL
	 f5Ty2qIuZzFg0HtFGOGQWP61yCSZ9cqZbXPqs/xJSwKCxz4Ie5DtE8RVHARYgdDqJFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=gp3xYcxt;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2CE7606A31D;
	Mon, 14 Dec 2026 09:07:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2CE7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=gp3xYcxt
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BE96aO622949928, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1797239196; bh=4Ly8gXjIGf4dTnUKBlak+gmSxIygO3y/v0FI/g6cgMk=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=gp3xYcxtOz1YvS88SWDPYV3W+USHCfMN6j9LXFXFKd6+SumcfZFzJ5Cx/rgIoLdIu
	 27sfeQvJzrDq+oBvez0Giw4dxrVCIVPfBL0Rc9WsoANumjf93rqrSzNQs8eqwCZwNr
	 xWmWvSDPGxkGeyvmbKhv5JsjBkMXlYddtiv7Aaz6HXruhbC2fwzXalpLLZj1nvU+NH
	 HLMnj2mZCBelWplyLndIZjBAS32IArBFI81Wf1I1DsJ8hC4LHmdeXnAwV3SwK0f6jb
	 yiJ2f8AiZNvqenYlRKvQb+ZPmFvvdf1dkFmO/K7bn2+5f9o8xnW3bpCQJP0CGO4ZPJ
	 wqZ6u4XJugJSA==
Received: from mail.realtek.com (rtkexhmbs04.realtek.com.tw[10.21.1.54])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BE96aO622949928
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Mon, 14 Dec 2026 17:06:36 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS04.realtek.com.tw (10.21.1.54) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 17:06:37 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS06.realtek.com.tw (10.21.1.56) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 17:06:36 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3%10]) with mapi id
 15.02.2562.058; Mon, 14 Dec 2026 17:06:36 +0800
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
Subject: RE: [PATCH net-next v11 05/12] r8152: split r8156_init by generation
 and factor out wait_autoload_done
Thread-Topic: [PATCH net-next v11 05/12] r8152: split r8156_init by generation
 and factor out wait_autoload_done
Thread-Index: AQHdhuUTo8olirK37U6wtbgLpGdRVbdYmJiAgAOsg+A=
Date: Mon, 14 Dec 2026 09:06:35 +0000
Message-ID: <a16a829db8044b4daf2d7d5202a73a40@realtek.com>
References: <20261208072343.2411-6-nic_swsd@realtek.com>
 <179706560527.3148.10772663047404834610@kernel.org>
In-Reply-To: <179706560527.3148.10772663047404834610@kernel.org>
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
IHI4MTUyOiB3YWl0X2F1dG9sb2FkX2RvbmUoKSBleHBvc2VzIHVuaW5pdCBzdGFjayByZXR1cm4g
aW4NCj4gICBvY3BfcmVhZF93b3JkKCkNCj4gDQo+IC0tDQo+IA0KPiA+IGRpZmYgLS1naXQgYS9k
cml2ZXJzL25ldC91c2IvcjgxNTIuYyBiL2RyaXZlcnMvbmV0L3VzYi9yODE1Mi5jDQo+ID4gLS0t
IGEvZHJpdmVycy9uZXQvdXNiL3I4MTUyLmMNCj4gPiArKysgYi9kcml2ZXJzL25ldC91c2Ivcjgx
NTIuYw0KPiA+IEBAIC00MTc3LDYgKzQxNzcsMjMgQEAgc3RhdGljIHUxNiByODE1M19waHlfc3Rh
dHVzKHN0cnVjdCByODE1MiAqdHAsDQo+IHUxNiBkZXNpcmVkKQ0KPiA+ICAgICAgIHJldHVybiBk
YXRhOw0KPiA+ICB9DQo+ID4NCj4gPiArc3RhdGljIGludCB3YWl0X2F1dG9sb2FkX2RvbmUoc3Ry
dWN0IHI4MTUyICp0cCkgew0KPiA+ICsgICAgIHUxNiBvY3BfZGF0YTsNCj4gPiArICAgICBpbnQg
cmV0Ow0KPiA+ICsNCj4gPiArICAgICByZXQgPSByZWFkX3BvbGxfdGltZW91dChvY3BfcmVhZF93
b3JkLCBvY3BfZGF0YSwNCj4gPiArICAgICAgICAgICAgICAgICAgICAgICAgICAgICB0ZXN0X2Jp
dChSVEw4MTUyX0lOQUNDRVNTSUJMRSwNCj4gJnRwLT5mbGFncykgfHwNCj4gPiArICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAob2NwX2RhdGEgJiBBVVRPTE9BRF9ET05FKSwNCj4gPiArICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAyMDAwMCwgMTAgKiBVU0VDX1BFUl9TRUMsIGZhbHNl
LCB0cCwNCj4gPiArICAgICAgICAgICAgICAgICAgICAgICAgICAgICBNQ1VfVFlQRV9QTEEsIFBM
QV9CT09UX0NUUkwpOw0KPiA+ICsNCj4gPiArICAgICBpZiAocmV0KQ0KPiA+ICsgICAgICAgICAg
ICAgZGV2X2VycigmdHAtPmludGYtPmRldiwgImF1dG9sb2FkIGRvbmUgdGltZW91dFxuIik7DQo+
ID4gKw0KPiA+ICsgICAgIHJldHVybiB0ZXN0X2JpdChSVEw4MTUyX0lOQUNDRVNTSUJMRSwgJnRw
LT5mbGFncykgPyAtRU5PREVWIDogMDsNCj4gPiArfQ0KPiA+ICsNCj4gPiAgc3RhdGljIHZvaWQg
cjgxNTNiX3Vwc19lbihzdHJ1Y3QgcjgxNTIgKnRwLCBib29sIGVuYWJsZSkgIHsNCj4gPiAgICAg
ICBpZiAoZW5hYmxlKSB7DQo+IA0KPiBbU2V2ZXJpdHk6IE1lZGl1bV0NCj4gcmVhZF9wb2xsX3Rp
bWVvdXQoKSBldmFsdWF0ZXMgdGhlIG9wIGJlZm9yZSB0aGUgY29uZGl0aW9uLCBib3RoIG9uIHRo
ZSBmaXJzdA0KPiBpdGVyYXRpb24gYW5kIGFmdGVyIGV2ZXJ5IHNsZWVwLCBzbyBvY3BfcmVhZF93
b3JkKCkgaXMgbm93IGNhbGxlZCBvbg0KPiBQTEFfQk9PVF9DVFJMIGV2ZW4gd2hlbiBSVEw4MTUy
X0lOQUNDRVNTSUJMRSBpcyBhbHJlYWR5IHNldC4gSW4gdGhhdCBjYXNlDQo+IGdlbmVyaWNfb2Nw
X3JlYWQoKSBiYWlscyBvdXQgd2l0aCAtRU5PREVWIHdpdGhvdXQgd3JpdGluZyB0byB0bXAsIGFu
ZA0KPiBvY3BfcmVhZF93b3JkKCkgc2hpZnRzLCBtYXNrcyBhbmQgcmV0dXJucyBhbiB1bmluaXRp
YWxpemVkIHN0YWNrIHZhbHVlLg0KPiANCj4gVGhlIGxvb3BzIGJlaW5nIHJlcGxhY2VkIGRpZCBu
b3QgZG8gdGhhdC4gVGhlIG9uZXMgaW4gcjgxNTNiX3Vwc19lbigpIGFuZA0KPiByODE1M2NfdXBz
X2VuKCkgdGVzdGVkIFJUTDgxNTJfSU5BQ0NFU1NJQkxFIGJlZm9yZSBlYWNoIHJlYWQsIGFuZCB0
aGUNCj4gb3RoZXJzIGluIHI4MTUzX2luaXQoKSwgcjgxNTNiX2luaXQoKSwgcjgxNTNjX2luaXQo
KSBhbmQNCj4gcjgxNTZfaW5pdCgpIHRlc3RlZCBpdCByaWdodCBhZnRlciBtc2xlZXAoKSwgYmVm
b3JlIHRoZSBuZXh0IHJlYWQuDQo+IA0KPiBXaXRoIHRoZSBoZWxwZXIsIHR3byBjYXNlcyBub3cg
cmV0dXJuIHVuaW5pdGlhbGl6ZWQgZGF0YSBmcm9tDQo+IG9jcF9yZWFkX3dvcmQoKToNCj4gDQo+
IC0gYSBkaXNjb25uZWN0IGR1cmluZyB0aGUgc2xlZXAsIGluIGFueSBvZiB0aGUgY29udmVydGVk
IGNhbGxlcnMNCj4gLSBhIGZhaWxlZCBVU0JfTUlTQ18wIHJlYWQgcmlnaHQgYmVmb3JlIHRoZSBj
YWxsIGluIHRoZSB1cHNfZW4gcGF0aHM7DQo+ICAgZ2V0X3JlZ2lzdGVycygpIGZpbGxzIGluIDB4
ZmYsIHNvIFBDVVRfU1RBVFVTIHN0aWxsIHJlYWRzIGFzIHNldA0KPiAgIHdoaWxlIHRoZSBmbGFn
IGdldHMgc2V0DQo+IA0KPiBGdW5jdGlvbmFsbHkgdGhlIHZhbHVlIGlzIGRpc2NhcmRlZCBiZWNh
dXNlIHRlc3RfYml0KCkgc2hvcnQtY2lyY3VpdHMgdGhlIGNvbmRpdGlvbi4NCj4gSG93ZXZlciwg
d2l0aCBDT05GSUdfS01TQU4gYW5kIHRoZSBkZWZhdWx0DQo+IENPTkZJR19LTVNBTl9DSEVDS19Q
QVJBTV9SRVRWQUw9eSB0aGUgcmV0dXJuIHZhbHVlIG9mDQo+IG9jcF9yZWFkX3dvcmQoKSBpcyBj
aGVja2VkIGVhZ2VybHksIHNvIGFuIG9yZGluYXJ5IHVucGx1ZyBkdXJpbmcgaW5pdCBvciByZXN1
bWUNCj4gd2lsbCBwcm9kdWNlIGFuIHVuaW5pdC12YWx1ZSByZXBvcnQuDQoNClRoZSByZWFkIGNh
biBydW4gYWZ0ZXIgUlRMODE1Ml9JTkFDQ0VTU0lCTEUgaXMgc2V0LCBidXQgdGhlIHZhbHVlIGlz
IG5ldmVyIHVzZWQuDQpJZiB0aGlzIGluZGVlZCBjYXVzZXMgYW4gaXNzdWUsIHRoZSByaWdodCBm
aXggbWF5IGJlIHRvIGluaXRpYWxpemUgYHRtcGAgaW4gdGhlDQpvY3BfcmVhZF8qIGhlbHBlcnMu
DQoNCj4gDQo+IENvdWxkIG9jcF9yZWFkX3dvcmQoKSBpbml0aWFsaXplIHRtcCAob3IgaGFuZGxl
IHRoZSBnZW5lcmljX29jcF9yZWFkKCkgZXJyb3IpPw0KPiBPciBzaG91bGQgd2FpdF9hdXRvbG9h
ZF9kb25lKCkgdGVzdCBSVEw4MTUyX0lOQUNDRVNTSUJMRSBiZWZvcmUgZWFjaCByZWFkDQo+IGxp
a2UgdGhlIG9sZCBsb29wcyBkaWQ/IFRoZSBmb3JtZXIgd291bGQgYWxzbyBjb3ZlciBvdGhlciBv
Y3BfcmVhZF93b3JkKCkNCj4gY2FsbGVycyB0aGF0IHJ1biBhZnRlciB0aGUgZGV2aWNlIGlzIGdv
bmUuDQo+IA0KPiAtLQ0KPiBTYXNoaWtvIEFJIHJldmlldyDCtw0KPiBodHRwczovL25ldGRldi1h
aS5ib3RzLmxpbnV4LmRldi9zYXNoaWtvLyMvcGF0Y2hzZXQvMjAyNjEyMDgwNzIzNDMuMjQxMS0x
LQ0KPiBuaWNfc3dzZCU0MHJlYWx0ZWsuY29tDQoNCkJlc3QgUmVnYXJkcywNCkNoaWgtS2FpDQo=
