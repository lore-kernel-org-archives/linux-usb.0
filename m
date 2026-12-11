Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.10.4.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796974408;
	b=mZyLkkO0nmrD1riLR2NKmJrdE1VArpZ0Y5/L/kggu1m6M512JsVk8ps/3ArTsVsLLeAg
	 wID/bNrgJlDBYUPXYcH79C+1CcTRqLL/LsjAqNHLUAO+Xg8FvI4mpDBf5AnHiryV8y1D5
	 x/XzAuCkZOVZp1NIakoHRleE0Tdz4qu31GagyWQD0w+2Qo7mwxevGWs0zkNYe+USnFvSs
	 f4R1+eTuBpCb1NT9jhc+NKnVx8D1uM9Er+4lzfdyeeLPFrFyDaQiGpJZuej8Gi8RZ9uIZ
	 IOmU6A90lVxkjPNpVSCzU4nIgROjjMbiPX49wbm4QWBooE2kMVMHQZ7CSCiAzXWIxmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796974408;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 Received:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-originating-ip:x-tm-as-product-ver:x-tm-as-result:
	 x-tmase-matchedrid:x-tm-as-user-approved-sender:
	 x-tm-as-user-blocked-sender:x-tmase-result:x-tmase-version:
	 x-tm-snts-smtp:Content-Type:MIME-Version:Content-Transfer-Encoding;
	bh=LC9AlSKduho9adc2vLW9cvpDpaRELiXg9diwt9PCA9g=;
	b=v+rexq/MCXIzc+xjSEK57LBoIrtz5qmjEEGbLVc7rc3maWenvUf+Qkn630wVz5QemxGV
	 yQs7ITVoZZBL6nxlUvme6yepURmJ6lli9nShNnB9itpwWs4KpS8WvThgp9th0hdRDKQ89
	 EoXKQyBty0oY39XRtjA61fmXzvmZS+noUIosqboDX7gTHRLdubxPREr+Bc9S/yJ1tErAl
	 3AXTUBnCstllZ3QmlbL10+wKylTg9hXwym/n6NZ4owpHtfd1ATqPJJmN4sraVyRB4UmPJ
	 hAt/nag6vUERtZ8TRki0Z7Z8a8WkysKq9A+0uoeyyrmsn5mrJbS2+rixlw5ahuxr9/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=asmedia.com.tw;
	spf=pass smtp.mailfrom=asmedia.com.tw;
	dkim=pass header.d=asmedia.com.tw header.i=@asmedia.com.tw header.a=rsa-sha256 header.s=asmediacomtw header.b=GGj8nfFR;
	arc=none smtp.remote-ip=103.10.4.13
Received: from ms.asus.com (ms.asus.com [103.10.4.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4868D606A31A
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 07:33:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4868D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=asmedia.com.tw
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=asmedia.com.tw
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=asmedia.com.tw header.i=@asmedia.com.tw header.a=rsa-sha256 header.s=asmediacomtw header.b=GGj8nfFR
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=asmedia.com.tw; i=@asmedia.com.tw; q=dns/txt;
  s=asmediacomtw; t=1796974408; x=1828510408;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:mime-version:content-transfer-encoding;
  bh=LC9AlSKduho9adc2vLW9cvpDpaRELiXg9diwt9PCA9g=;
  b=GGj8nfFRMgcorIn8f5VpbFVarailrTcQuMdy+CPw/lQ9meQk3lgRbyfW
   6R6SxuIXxClirYql7MSCemQsW5KvgMho1ayNpX3JyfuLfguiPzZg6GZ1w
   B7NfIruyvCyLxUbPh47MMDSy6IMVoWTJ1KPKYc6MVAjidNHMN8NHpkRMr
   8=;
X-CSE-ConnectionGUID: frXsqZhRRU6UanKYwvCz3Q==
X-CSE-MsgGUID: oveh2+cTTTaK5V7D9rwdqA==
Received: from unknown (HELO APZA004TMD.corpnet.asus) ([172.22.47.64])
  by ms.asus.com with ESMTP; 11 Dec 2026 15:33:18 +0800
Received: from APZA005TMD.corpnet.asus (172.22.47.65) by
 APZA004TMD.corpnet.asus (172.22.47.64) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 11 Dec 2026 15:33:12 +0800
Received: from APZA005TMD.corpnet.asus ([172.22.47.65]) by
 APZA005TMD.corpnet.asus ([172.22.47.65]) with mapi id 15.02.2562.058; Fri, 11
 Dec 2026 15:33:12 +0800
From: =?utf-8?B?WWQgVHNlbmco5pu+6KOV6YGUKQ==?= <Yd_Tseng@asmedia.com.tw>
To: =?utf-8?B?Q2hsb2UgQ2hlbijpmbPmgJ3nqY4p?= <Chloe_Chen@asmedia.com.tw>,
	"Mika Westerberg" <mika.westerberg@linux.intel.com>,
	=?utf-8?B?QWNoaW0gTMO2YmJlcnQ=?= <aloebbert@gmx.de>
CC: Jiayi Li <lijiayi@kylinos.cn>, Srinath Janakiraman <vjsrinath@live.com>,
	"linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>, Mika Westerberg
	<westeri@kernel.org>, Andreas Noever <andreas.noever@gmail.com>, "Yehezkel
 Bernat" <YehezkelShB@gmail.com>, Mario Limonciello <superm1@kernel.org>
Subject: RE: thunderbolt: ASM4242 host DP IN not re-added after S3 resume, DP
 tunnel never re-established
Thread-Topic: thunderbolt: ASM4242 host DP IN not re-added after S3 resume, DP
 tunnel never re-established
Thread-Index: AQHdhwbvlq7gKYN4mEm6F+qLGX1QxbdXcCmQgAABjaA=
Date: Fri, 11 Dec 2026 07:33:12 +0000
Message-ID: <0af641c3533f49d6b03edd36de14d73f@asmedia.com.tw>
References: <CC6P220MB7594715B4C665C693D05AE5059C4482@CC6P220MB759471.NAMP220.PROD.OUTLOOK.COM>
 <hN9_wFK2S7KjTWtlxi8d6Q@gmx.de>
 <b3d7e223-f12c-45c5-8ca0-a6d170a51587@kylinos.cn>
 <AhtXzdDHSnm27aSW957XQA@gmx.de>
 <20261208112607.GF3985361@black.igk.intel.com>
 <168628f8472f4f3a8c47edec310be427@asmedia.com.tw>
In-Reply-To: <168628f8472f4f3a8c47edec310be427@asmedia.com.tw>
Accept-Language: zh-TW, en-US
Content-Language: zh-TW
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-tm-as-product-ver: SMEX-14.0.0.3239-9.1.2019-30374.005
x-tm-as-result: No-10--14.529100-8.000000
x-tmase-matchedrid: 8HRzLDxxDPAuv++HU7VXr+IW08b6MPHeRBE64K/cQwSRnjfvXVSKt4mq
	h8GtmpeZPe67f6M5aHx3Oh2rlE+6upTfOGJDDXGUcx5gbbFQmwQIqNyN3IdSxSOhLdwExcBRdPQ
	2JTiaKeKch9XTAtsAQvJcoSTokeZDayXUELx3zItpHZaVkrZX0mgHItrnhZs1dHC0FtqTt2gReh
	ZYgJ2eEIVBUgECW+18YE38+uEhrl9+N4NYc/mWr8E4zxW+fMHilR7tN56aWVVGKli0QtbZvvQU3
	xfmX1AMSJqIey5SlrmFFNhT+7VbhkSHNK89MFZzzY1zaa89l0tvJQwByUH6OF9+IUW9clS+RT7m
	cGt40zgeYGBmpB5ZxjYVqQh6vq8T3BCyGAt7g5Kt/Tca+iJ/901PNCqyOwZWTlFLz4Erk0djc99
	KY0Ed8qODSWu0oxbK1zcUUBIwsblaOxpgjiWHdfix+FT6UlfrU9D8gZ7zYu1GiRCsOEEHYosAMg
	/4cQi8FOxrLlRJWi5TBSJ1O/NghICqoCuNQygRPITP0SnXzNTtX7v8NA6mzA==
x-tm-as-user-approved-sender: No
x-tm-as-user-blocked-sender: No
x-tmase-result: 10--14.529100-8.000000
x-tmase-version: SMEX-14.0.0.3239-9.1.2019-30374.005
x-tm-snts-smtp: 26181FD97AEA95BD827D2EC2C0EF7E815878855A29AF2A8B804CAEAC721101052000:8
Content-Type: text/plain; charset="utf-8"
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: base64

SGkgTWlrYSwNCg0KQVNNZWRpYSBwZXJpb2RpY2FsbHkgcmVsZWFzZXMgZm9ybWFsIEFTTTQyNDIg
ZmlybXdhcmUsIGFsb25nIHdpdGggYQ0KZmlybXdhcmUgdXBkYXRlIHRvb2wsIHRvIE9FTSBjdXN0
b21lcnMgYmFzZWQgb24gdGhlaXIgZmVlZGJhY2suIE9uY2UNCnZhbGlkYXRlZCBieSB0aGUgT0VN
LCB0aGUgZmlybXdhcmUgaXMgZGlzdHJpYnV0ZWQgdG8gZW5kIHVzZXJzIHRocm91Z2gNCnRoZSBP
RU0ncyBvd24gY2hhbm5lbHMuDQoNClJlZ2FyZGluZyBUaHVuZGVyYm9sdCBkcml2ZXJzIGZvciBM
aW51eCwgDQphcmUgdGhlcmUgYW55IHBsYW5zIHRvIHN1cHBvcnQgVVNCNCBHZW4tVCAoVVNCMyBH
ZW4tVCB0dW5uZWxpbmcpPw0KDQpUaGFuayB5b3UsDQpZRA0KDQotLS0tLU9yaWdpbmFsIE1lc3Nh
Z2UtLS0tLQ0KRnJvbTogQ2hsb2UgQ2hlbijpmbPmgJ3nqY4pIDxDaGxvZV9DaGVuQGFzbWVkaWEu
Y29tLnR3PiANClNlbnQ6IEZyaWRheSwgRGVjZW1iZXIgMTEsIDIwMjYgMzoyMSBQTQ0KVG86IE1p
a2EgV2VzdGVyYmVyZyA8bWlrYS53ZXN0ZXJiZXJnQGxpbnV4LmludGVsLmNvbT47IEFjaGltIEzD
tmJiZXJ0IDxhbG9lYmJlcnRAZ214LmRlPjsgWWQgVHNlbmco5pu+6KOV6YGUKSA8WWRfVHNlbmdA
YXNtZWRpYS5jb20udHc+DQpDYzogSmlheWkgTGkgPGxpamlheWlAa3lsaW5vcy5jbj47IFNyaW5h
dGggSmFuYWtpcmFtYW4gPHZqc3JpbmF0aEBsaXZlLmNvbT47IGxpbnV4LXVzYkB2Z2VyLmtlcm5l
bC5vcmc7IE1pa2EgV2VzdGVyYmVyZyA8d2VzdGVyaUBrZXJuZWwub3JnPjsgQW5kcmVhcyBOb2V2
ZXIgPGFuZHJlYXMubm9ldmVyQGdtYWlsLmNvbT47IFllaGV6a2VsIEJlcm5hdCA8WWVoZXprZWxT
aEJAZ21haWwuY29tPjsgTWFyaW8gTGltb25jaWVsbG8gPHN1cGVybTFAa2VybmVsLm9yZz4NClN1
YmplY3Q6IFJFOiB0aHVuZGVyYm9sdDogQVNNNDI0MiBob3N0IERQIElOIG5vdCByZS1hZGRlZCBh
ZnRlciBTMyByZXN1bWUsIERQIHR1bm5lbCBuZXZlciByZS1lc3RhYmxpc2hlZA0KDQpIaSBhbGws
DQoNClRoYW5rIHlvdSBmb3IgcmVhY2hpbmcgb3V0LiBZZCBUc2VuZyggQVNNZWRpYSByZXByZXNl
bnRhdGl2ZSkgd291bGQgYmUgZGlyZWN0bHkgaW52b2x2ZWQgaW4gdGhpcyBkaXNjdXNzaW9uLCBz
byBJIGhhdmUgYWRkZWQgdGhlbSB0byB0aGlzIHRocmVhZC4NCg0KQmVzdCByZWdhcmRzLA0KU3p1
eWluZw0KDQotLS0tLU9yaWdpbmFsIE1lc3NhZ2UtLS0tLQ0KRnJvbTogTWlrYSBXZXN0ZXJiZXJn
IDxtaWthLndlc3RlcmJlcmdAbGludXguaW50ZWwuY29tPg0KU2VudDogVHVlc2RheSwgRGVjZW1i
ZXIgOCwgMjAyNiA3OjI2IFBNDQpUbzogQWNoaW0gTMO2YmJlcnQgPGFsb2ViYmVydEBnbXguZGU+
DQpDYzogSmlheWkgTGkgPGxpamlheWlAa3lsaW5vcy5jbj47IFNyaW5hdGggSmFuYWtpcmFtYW4g
PHZqc3JpbmF0aEBsaXZlLmNvbT47IGxpbnV4LXVzYkB2Z2VyLmtlcm5lbC5vcmc7IE1pa2EgV2Vz
dGVyYmVyZyA8d2VzdGVyaUBrZXJuZWwub3JnPjsgQW5kcmVhcyBOb2V2ZXIgPGFuZHJlYXMubm9l
dmVyQGdtYWlsLmNvbT47IFllaGV6a2VsIEJlcm5hdCA8WWVoZXprZWxTaEJAZ21haWwuY29tPjsg
TWFyaW8gTGltb25jaWVsbG8gPHN1cGVybTFAa2VybmVsLm9yZz47IENobG9lIENoZW4o6Zmz5oCd
56mOKSA8Q2hsb2VfQ2hlbkBhc21lZGlhLmNvbS50dz4NClN1YmplY3Q6IFJlOiB0aHVuZGVyYm9s
dDogQVNNNDI0MiBob3N0IERQIElOIG5vdCByZS1hZGRlZCBhZnRlciBTMyByZXN1bWUsIERQIHR1
bm5lbCBuZXZlciByZS1lc3RhYmxpc2hlZA0KDQpFeHRlcm5hbCBlbWFpbCA6IEVuc3VyZSB5b3Vy
IGVtYWlsIGlzIHNlY3VyZSBiZWZvcmUgb3BlbmluZyBsaW5rcyBhbmQgYXR0YWNobWVudHMuDQoN
CkhpLA0KDQpPbiBUdWUsIERlYyAwOCwgMjAyNiBhdCAwOTo1Nzo1NkFNICswMTAwLCBBY2hpbSBM
w7ZiYmVydCB3cm90ZToNCj4gSGksDQo+IA0KPiBPbiBUdWVzZGF5LCA4LiBEZWNlbWJlciAyMDI2
IDAzOjA5OjUzIENFVCBKaWF5aSBMaSB3cm90ZToNCj4gPiBIaSwNCj4gPiANCj4gPiDlnKggMjAy
Ni8xMi83IDIwOjEzLCBBY2hpbSBMw7ZiYmVydCA6DQo+ID4gPiBNYXkgSSBhc2s6IGhvdyB3YXMg
dGhlIEFTTTQyNDIgZmlybXdhcmUgdXBkYXRlIHN1cHBsaWVkIGluIHlvdXIgY2FzZT8NCj4gPiA+
IC0gd2FzIGl0IHBhcnQgb2YgYSBCSU9TIHVwZGF0ZT8NCj4gPiA+IC0gb3Igd2FzIGl0IHBhcnQg
b2YgYSBkcml2ZXIgdXBkYXRlPyBJZiBzbywgZm9yIHdoaWNoIGNvbXBvbmVudCANCj4gPiA+IChj
aGlwc2V0LCBVU0IsIG9yIGFueXRoaW5nIGVsc2UpPw0KPiA+IA0KPiA+IEkgY2hlY2tlZCB3aXRo
IHRoZSBPRU0uIFRoZXkgZ290IHRoZSBBU000MjQyIGZpcm13YXJlIGZyb20gdGhlaXIgDQo+ID4g
ZGlzdHJpYnV0b3IgYXMgYSBzdGFuZGFsb25lIGltYWdlIChOVk0gMjAwMDEyLjI1MDgxMSkgYW5k
IGZsYXNoZWQgaXQgDQo+ID4gZGlyZWN0bHkgdXNpbmcgYSBoYXJkd2FyZSBwcm9ncmFtbWVyLg0K
PiA+IA0KPiA+IEJlc3QgcmVnYXJkcywNCj4gPiBKaWF5aQ0KPiANCj4gbWFueSB0aGFua3MgZm9y
IHRoZSBpbmZvIGFuZCBmb3IgY2hlY2tpbmcgd2l0aCB0aGUgT0VNLg0KDQpBZGRpbmcgQVNNZWRp
YSByZXByZXNlbnRhdGl2ZSAoU3p1eWluZyBDaGVuKSBpbiBjYXNlIHRoZXJlIGlzIGFuIHVwZGF0
ZSBhdmFpbGFibGUgZm9yIE9FTXMgKGFuZCB0aGVuIGl0IHdvdWxkIGFsbG93IHVzIHRvIGtlZXAg
dGhlIGV4aXN0aW5nIGJlaGF2aW91ciBvZiByZWFjdGluZyBvbmx5IG9uIHRoZSBEUCBJTiBwbHVn
IGV2ZW50cykuDQoNCjxwPjwvcD4NCj09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09
PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09
PT09PT09PT09PT09PT09PT09PT09PQ0KVGhpcyBlbWFpbCBhbmQgYW55IGF0dGFjaG1lbnRzIHRv
IGl0IGNvbnRhaW4gY29uZmlkZW50aWFsIGluZm9ybWF0aW9uIGFuZCBhcmUgaW50ZW5kZWQgc29s
ZWx5IGZvciB0aGUgdXNlIG9mIHRoZSBpbmRpdmlkdWFsIHRvIHdob20gaXQgDQppcyBhZGRyZXNz
ZWQuSWYgeW91IGFyZSBub3QgdGhlIGludGVuZGVkIHJlY2lwaWVudCBvciByZWNlaXZlIGl0IGFj
Y2lkZW50YWxseSwgcGxlYXNlIGltbWVkaWF0ZWx5IG5vdGlmeSB0aGUgc2VuZGVyIGJ5IGUtbWFp
bCBhbmQgZGVsZXRlIA0KdGhlIG1lc3NhZ2UgYW5kIGFueSBhdHRhY2htZW50cyBmcm9tIHlvdXIg
Y29tcHV0ZXIgc3lzdGVtLCBhbmQgZGVzdHJveSBhbGwgaGFyZCBjb3BpZXMuIElmIGFueSwgcGxl
YXNlIGJlIGFkdmlzZWQgdGhhdCBhbnkgdW5hdXRob3JpemVkIA0KZGlzY2xvc3VyZSwgY29weWlu
ZywgZGlzdHJpYnV0aW9uIG9yIGFueSBhY3Rpb24gdGFrZW4gb3Igb21pdHRlZCBpbiByZWxpYW5j
ZSBvbiB0aGlzLCBpcyBpbGxlZ2FsIGFuZCBwcm9oaWJpdGVkLiBGdXJ0aGVybW9yZSwgYW55IHZp
ZXdzIA0Kb3Igb3BpbmlvbnMgZXhwcmVzc2VkIGFyZSBzb2xlbHkgdGhvc2Ugb2YgdGhlIGF1dGhv
ciBhbmQgZG8gbm90IHJlcHJlc2VudCB0aG9zZSBvZiBBU01lZGlhIFRlY2hub2xvZ3kgSW5jLiBU
aGFuayB5b3UgZm9yIHlvdXIgY29vcGVyYXRpb24uDQo9PT09PT09PT09PT09PT09PT09PT09PT09
PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09
PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT0K

