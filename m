Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.10.4.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796980767;
	b=OBHTe1kK/IRJV8yj7SrCWYxH9CeeZQQOummzOGsSGuY6x77sBly/i31ueYdwwxa2LmNJ
	 D++0AqP5Zzk8TrSE57uSjIi3pJvqR+k5VkV4gqn+BLp99E1wi5veG+qK0m5C5yfWvvKNl
	 YEGNjRuWe5jnIZJaC7UmKexCWfXoWxjYm6sqmXt6lQ8nia0M9AKV0FhmFu7L0sff5e92a
	 /3tbNRP2FdFEmt988uFXUP1BpsxYWHbkmTQ2Pwl+Bcd9hK7nNjUe3TjpyXysmqS1Xke8J
	 hFGq+Cq31yYCm99ytXaUjY3zfyqAxceHAwJnqRplhWrbM+vGwWKI6nHRBsaMp54kcbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796980767;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 Received:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-originating-ip:x-tm-as-product-ver:x-tm-as-result:
	 x-tmase-matchedrid:x-tm-as-user-approved-sender:
	 x-tm-as-user-blocked-sender:x-tmase-result:x-tmase-version:
	 x-tm-snts-smtp:Content-Type:MIME-Version:Content-Transfer-Encoding;
	bh=YPr8TJ8Zj6TpNqTdtllLWiSp7rSisGZ+FblZ3c5y6do=;
	b=KjywiIWSZn6gkZkUi3k/NUx8kMg2TGIfWVKjcfj2oQSwOO6P6zmwjLQh95eSlnB1dhnB
	 tWX7MDoaakXifoKFgEmuZXr9R+jjuif2lzp9Ppboxq6a9TsexeGkRIX9SwekbYEIQhoQQ
	 n2LKFSogZ4PcfTyFIW6D34fEHa+EriLivO3lyaI1WAwMd3xDmAF89cBvXYWx1FhgbmLUZ
	 hqn20m9/awql0Zv5q9HCcFnT4aRm1uj6Y8kRj1/2rY2ZBtLyHqhm8icF3bNr7hAx/ndsD
	 1mFG7K23vh2Ft5MIvI2DjDb2FclvtJZVIQgaZX/7Wq8hcWkDYTEEBN70qCpT79k14Pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=asmedia.com.tw;
	spf=pass smtp.mailfrom=asmedia.com.tw;
	dkim=pass header.d=asmedia.com.tw header.i=@asmedia.com.tw header.a=rsa-sha256 header.s=asmediacomtw header.b="d4/NKLD1";
	arc=none smtp.remote-ip=103.10.4.13
Received: from ms.asus.com (ms.asus.com [103.10.4.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD93E606A331
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 09:19:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD93E606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=asmedia.com.tw
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=asmedia.com.tw
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=asmedia.com.tw header.i=@asmedia.com.tw header.a=rsa-sha256 header.s=asmediacomtw header.b=d4/NKLD1
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=asmedia.com.tw; i=@asmedia.com.tw; q=dns/txt;
  s=asmediacomtw; t=1796980767; x=1828516767;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:mime-version:content-transfer-encoding;
  bh=YPr8TJ8Zj6TpNqTdtllLWiSp7rSisGZ+FblZ3c5y6do=;
  b=d4/NKLD1a9hY4JwM5BJx67rtWBG04p2zeH0jYJ+ewGbbopL6iy4gLXKC
   VIK4yZ5Mu3BaxjH1kwBlXkWsXjSo4eCum3cpupA0k4DfbW3xLE1/xeTOD
   MCaQ1aARahkLm+tK7oci8xNIL08wTJSvdUsUe8qk//KEd1dXWnuyvP1dE
   U=;
X-CSE-ConnectionGUID: 2iHmp6ODSSW2ZPmfaxgQiQ==
X-CSE-MsgGUID: k2gPB16/Sf+706mYXGbbCg==
Received: from unknown (HELO APZA005TMD.corpnet.asus) ([172.22.47.65])
  by ms.asus.com with ESMTP; 11 Dec 2026 17:19:24 +0800
Received: from APZA006TMD.corpnet.asus (172.22.47.66) by
 APZA005TMD.corpnet.asus (172.22.47.65) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 11 Dec 2026 17:19:23 +0800
Received: from APZA006TMD.corpnet.asus ([172.22.47.66]) by
 APZA006TMD.corpnet.asus ([172.22.47.66]) with mapi id 15.02.2562.058; Fri, 11
 Dec 2026 17:19:23 +0800
From: =?utf-8?B?WWQgVHNlbmco5pu+6KOV6YGUKQ==?= <Yd_Tseng@asmedia.com.tw>
To: Mika Westerberg <westeri@kernel.org>
CC: =?utf-8?B?Q2hsb2UgQ2hlbijpmbPmgJ3nqY4p?= <Chloe_Chen@asmedia.com.tw>,
	"Mika Westerberg" <mika.westerberg@linux.intel.com>,
	=?utf-8?B?QWNoaW0gTMO2YmJlcnQ=?= <aloebbert@gmx.de>, Jiayi Li
	<lijiayi@kylinos.cn>, Srinath Janakiraman <vjsrinath@live.com>,
	"linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>, Andreas Noever
	<andreas.noever@gmail.com>, Yehezkel Bernat <YehezkelShB@gmail.com>, "Mario
 Limonciello" <superm1@kernel.org>
Subject: RE: thunderbolt: ASM4242 host DP IN not re-added after S3 resume, DP
 tunnel never re-established
Thread-Topic: thunderbolt: ASM4242 host DP IN not re-added after S3 resume, DP
 tunnel never re-established
Thread-Index: AQHdhwbvlq7gKYN4mEm6F+qLGX1QxbdXcCmQgAABjaD//4QOgIAAmkJQ
Date: Fri, 11 Dec 2026 09:19:23 +0000
Message-ID: <f4bb61fbd78c4b928e5c1c2b531d3647@asmedia.com.tw>
References: <CC6P220MB7594715B4C665C693D05AE5059C4482@CC6P220MB759471.NAMP220.PROD.OUTLOOK.COM>
 <hN9_wFK2S7KjTWtlxi8d6Q@gmx.de>
 <b3d7e223-f12c-45c5-8ca0-a6d170a51587@kylinos.cn>
 <AhtXzdDHSnm27aSW957XQA@gmx.de>
 <20261208112607.GF3985361@black.igk.intel.com>
 <168628f8472f4f3a8c47edec310be427@asmedia.com.tw>
 <0af641c3533f49d6b03edd36de14d73f@asmedia.com.tw>
 <20261211075519.GE14338@thinkpad>
In-Reply-To: <20261211075519.GE14338@thinkpad>
Accept-Language: zh-TW, en-US
Content-Language: zh-TW
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-tm-as-product-ver: SMEX-14.0.0.3239-9.1.2019-30374.006
x-tm-as-result: No-10--17.549800-8.000000
x-tmase-matchedrid: +gTBWF+Z0RMuv++HU7VXr+IW08b6MPHeRBE64K/cQwSRnjfvXVSKt2Y5
	NRUQV4GM3mTHI55vLT0R3CicCaXLpQnNYZr04T6Rfd4lt4Uu/XRkrVIXZHd52BRn/+Npk8xq1di
	crL1mpsa35KQYQXaCqUGgeYFOdtFparoq2fxRivVLH2YCHEpiPQ3e+GhECgXXR99e0KXaEUx3K8
	lh8IcqyS+9xHN5tJvV0sFMRu140FCgTULM5A1agOPWD5i8ea8mo4iCakRRMU2TgsjBd3wN/3x3g
	8lIFQhfqCfUgy5gT1D6QmzTowPgRpTfOGJDDXGUcx5gbbFQmwQIqNyN3IdSxYRNexATNUuijUbH
	KinL4HDv9SjylsZ/dQYC5Nk3Edxo3OpFY8cedIuwHXnHVkAsxb2XNUZZqZaAjWDfMO3Wy/m/2tJ
	3foSBQtCgcFayVUiIB73xunbyKroqEc0vgV1Q5sr+F4iLXZmLT/ErSMBW5AQ=
x-tm-as-user-approved-sender: No
x-tm-as-user-blocked-sender: No
x-tmase-result: 10--17.549800-8.000000
x-tmase-version: SMEX-14.0.0.3239-9.1.2019-30374.006
x-tm-snts-smtp: 4E3CB7C9815A5263EB86294CD6B8E9E18B1D215CF46346C21EA74B1C82849F402000:8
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

SGkgTWlrYSwNCg0KWWVzLCBJIGNvbmZpcm1lZCB0aGF0IHRoaXMgaXNzdWUgaXMgcmVzb2x2ZWQg
aW4gZmlybXdhcmUgdmVyc2lvbg0KMjAyNjA1MjAgYW5kIGxhdGVyIHZlcnNpb25zLCBhIGRyaXZl
ciBwYXRjaCBpcyBub3QgcmVxdWlyZWQuDQoNCj4+IFJlZ2FyZGluZyBUaHVuZGVyYm9sdCBkcml2
ZXJzIGZvciBMaW51eCwgYXJlIHRoZXJlIGFueSBwbGFucyB0byANCj4+IHN1cHBvcnQgVVNCNCBH
ZW4tVCAoVVNCMyBHZW4tVCB0dW5uZWxpbmcpPw0KPlllcywgaXQncyBiZWluZyB3b3JrZWQgb24u
DQpJcyB0aGVyZSBhIGRyYWZ0IHZlcnNpb24gYXZhaWxhYmxlIHRoYXQgd2UgY291bGQgaGVscCB0
ZXN0IGFuZCByZXZpc2U/DQoNClRoYW5rIHlvdSwNCllEDQoNCi0tLS0tT3JpZ2luYWwgTWVzc2Fn
ZS0tLS0tDQpGcm9tOiBNaWthIFdlc3RlcmJlcmcgPHdlc3RlcmlAa2VybmVsLm9yZz4gDQpTZW50
OiBGcmlkYXksIERlY2VtYmVyIDExLCAyMDI2IDM6NTUgUE0NClRvOiBZZCBUc2VuZyjmm77oo5Xp
gZQpIDxZZF9Uc2VuZ0Bhc21lZGlhLmNvbS50dz4NCkNjOiBDaGxvZSBDaGVuKOmZs+aAneepjikg
PENobG9lX0NoZW5AYXNtZWRpYS5jb20udHc+OyBNaWthIFdlc3RlcmJlcmcgPG1pa2Eud2VzdGVy
YmVyZ0BsaW51eC5pbnRlbC5jb20+OyBBY2hpbSBMw7ZiYmVydCA8YWxvZWJiZXJ0QGdteC5kZT47
IEppYXlpIExpIDxsaWppYXlpQGt5bGlub3MuY24+OyBTcmluYXRoIEphbmFraXJhbWFuIDx2anNy
aW5hdGhAbGl2ZS5jb20+OyBsaW51eC11c2JAdmdlci5rZXJuZWwub3JnOyBBbmRyZWFzIE5vZXZl
ciA8YW5kcmVhcy5ub2V2ZXJAZ21haWwuY29tPjsgWWVoZXprZWwgQmVybmF0IDxZZWhlemtlbFNo
QkBnbWFpbC5jb20+OyBNYXJpbyBMaW1vbmNpZWxsbyA8c3VwZXJtMUBrZXJuZWwub3JnPg0KU3Vi
amVjdDogUmU6IHRodW5kZXJib2x0OiBBU000MjQyIGhvc3QgRFAgSU4gbm90IHJlLWFkZGVkIGFm
dGVyIFMzIHJlc3VtZSwgRFAgdHVubmVsIG5ldmVyIHJlLWVzdGFibGlzaGVkDQoNCkV4dGVybmFs
IGVtYWlsIDogRW5zdXJlIHlvdXIgZW1haWwgaXMgc2VjdXJlIGJlZm9yZSBvcGVuaW5nIGxpbmtz
IGFuZCBhdHRhY2htZW50cy4NCg0KSGksDQoNCk9uIEZyaSwgRGVjIDExLCAyMDI2IGF0IDA3OjMz
OjEyQU0gKzAwMDAsIFlkIFRzZW5nKOabvuijlemBlCkgd3JvdGU6DQo+IEFTTWVkaWEgcGVyaW9k
aWNhbGx5IHJlbGVhc2VzIGZvcm1hbCBBU000MjQyIGZpcm13YXJlLCBhbG9uZyB3aXRoIGEgDQo+
IGZpcm13YXJlIHVwZGF0ZSB0b29sLCB0byBPRU0gY3VzdG9tZXJzIGJhc2VkIG9uIHRoZWlyIGZl
ZWRiYWNrLiBPbmNlIA0KPiB2YWxpZGF0ZWQgYnkgdGhlIE9FTSwgdGhlIGZpcm13YXJlIGlzIGRp
c3RyaWJ1dGVkIHRvIGVuZCB1c2VycyB0aHJvdWdoIA0KPiB0aGUgT0VNJ3Mgb3duIGNoYW5uZWxz
Lg0KDQpPa2F5IHRoYW5rcyBmb3IgY29uZmlybWluZy4gQ2FuIHlvdSBhbHNvIGNvbmZpcm0gdGhh
dCB0aGUgRFAgSU4gcGx1ZyBldmVudCBpc3N1ZSB3aGVuIGhvc3Qgcm91dGVyIGlzIGVudW1lcmF0
ZWQsIGlzIHJlc29sdmVkIGluIHRoZSByZWNlbnQgZmlybXdhcmVzIGF2YWlsYWJsZSB0byBPRU1T
Pw0KDQooSSdtIGhvcGluZyB3ZSBkb24ndCBuZWVkIHRvIGFkZCBhbnkgcXVpcmsgY29kZSB0byB0
aGUga2VybmVsKQ0KDQo+IFJlZ2FyZGluZyBUaHVuZGVyYm9sdCBkcml2ZXJzIGZvciBMaW51eCwg
YXJlIHRoZXJlIGFueSBwbGFucyB0byANCj4gc3VwcG9ydCBVU0I0IEdlbi1UIChVU0IzIEdlbi1U
IHR1bm5lbGluZyk/DQoNClllcywgaXQncyBiZWluZyB3b3JrZWQgb24uDQoNCjxwPjwvcD4NCj09
PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09
PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PQ0K
VGhpcyBlbWFpbCBhbmQgYW55IGF0dGFjaG1lbnRzIHRvIGl0IGNvbnRhaW4gY29uZmlkZW50aWFs
IGluZm9ybWF0aW9uIGFuZCBhcmUgaW50ZW5kZWQgc29sZWx5IGZvciB0aGUgdXNlIG9mIHRoZSBp
bmRpdmlkdWFsIHRvIHdob20gaXQgDQppcyBhZGRyZXNzZWQuSWYgeW91IGFyZSBub3QgdGhlIGlu
dGVuZGVkIHJlY2lwaWVudCBvciByZWNlaXZlIGl0IGFjY2lkZW50YWxseSwgcGxlYXNlIGltbWVk
aWF0ZWx5IG5vdGlmeSB0aGUgc2VuZGVyIGJ5IGUtbWFpbCBhbmQgZGVsZXRlIA0KdGhlIG1lc3Nh
Z2UgYW5kIGFueSBhdHRhY2htZW50cyBmcm9tIHlvdXIgY29tcHV0ZXIgc3lzdGVtLCBhbmQgZGVz
dHJveSBhbGwgaGFyZCBjb3BpZXMuIElmIGFueSwgcGxlYXNlIGJlIGFkdmlzZWQgdGhhdCBhbnkg
dW5hdXRob3JpemVkIA0KZGlzY2xvc3VyZSwgY29weWluZywgZGlzdHJpYnV0aW9uIG9yIGFueSBh
Y3Rpb24gdGFrZW4gb3Igb21pdHRlZCBpbiByZWxpYW5jZSBvbiB0aGlzLCBpcyBpbGxlZ2FsIGFu
ZCBwcm9oaWJpdGVkLiBGdXJ0aGVybW9yZSwgYW55IHZpZXdzIA0Kb3Igb3BpbmlvbnMgZXhwcmVz
c2VkIGFyZSBzb2xlbHkgdGhvc2Ugb2YgdGhlIGF1dGhvciBhbmQgZG8gbm90IHJlcHJlc2VudCB0
aG9zZSBvZiBBU01lZGlhIFRlY2hub2xvZ3kgSW5jLiBUaGFuayB5b3UgZm9yIHlvdXIgY29vcGVy
YXRpb24uDQo9PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09
PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09
PT09PT09PT0K

