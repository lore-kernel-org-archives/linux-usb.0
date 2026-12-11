Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.10.4.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796973675;
	b=qcl1yd5Lmg5feMjiIfwO0uyy02J5t9MJTe3NLe3zAtx82vQxHiTc2zjV896eYEcO+uys
	 GtZvfwVJwHy6rg2qklvnWbJjlVYHpLvGIMst1YCJM5QKQrF1anBuBHLZNDelk0GFJEifZ
	 1r7SOcx3LvNuaFlkcEC8dY9eGQmGMtJ39OkKbR2t7jficMOoCR+9jyXxwEvXL9AYGAxPf
	 UuTI3KiXKZezE/emedrpfI7JnHw4HzUvJ33Q2ph30P5XzaRPuDFUOV8JOW//Q+3AOQ9OY
	 V/kISkrPRcONgQO+UnfY8Jc9d4Cj0mNeqOFU8ywpy/O2kebA1WUx5xbRbmF1RotlA2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796973675;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 Received:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-originating-ip:x-tm-as-product-ver:x-tm-as-result:
	 x-tmase-matchedrid:x-tm-as-user-approved-sender:
	 x-tm-as-user-blocked-sender:x-tmase-result:x-tmase-version:
	 x-tm-snts-smtp:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=RhA2dqn9wgY+XgHL5pu0DtyteA+Q00Q7XwwNeJzvgaA=;
	b=1E6xtmw4kaGemTOsk+U2W1LDpauUCFWVCXq0N5A/XyzozKjO6yMajxXTm8gQ+AtgzB2K
	 o32QI0dRZx35b/ifo/o3DKekltXEf6Z0tmXDEMWPZg1+4Xyt5zMFNv0Q600PdtqLVLACj
	 lkjMXBE+8keiaEDER+SMZhyRQN+jFBb4xqUj1x5yn8hB7ojF63T7YEBKd3BbvH2i94lfo
	 sDQov0M8S+MGQtnaPSXzsrGDsn4pCXQJP2oODq+j0Zrpig9PybKuaLyJkzNtiRJtYLUAq
	 HCPBH73SZjWSaRmawOYxWKR5GPtkWx5hhjhh/pGgaUe/nJArjHOPaaNIGlSj7xqE4Kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=asmedia.com.tw;
	spf=pass smtp.mailfrom=asmedia.com.tw;
	dkim=pass header.d=asmedia.com.tw header.i=@asmedia.com.tw header.a=rsa-sha256 header.s=asmediacomtw header.b=XkBftFEo;
	arc=none smtp.remote-ip=103.10.4.13
Received: from ms.asus.com (ms.asus.com [103.10.4.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6DE1606A339
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 07:21:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6DE1606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=asmedia.com.tw
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=asmedia.com.tw
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=asmedia.com.tw header.i=@asmedia.com.tw header.a=rsa-sha256 header.s=asmediacomtw header.b=XkBftFEo
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=asmedia.com.tw; i=@asmedia.com.tw; q=dns/txt;
  s=asmediacomtw; t=1796973675; x=1828509675;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=RhA2dqn9wgY+XgHL5pu0DtyteA+Q00Q7XwwNeJzvgaA=;
  b=XkBftFEoGyUHSjCA0h3l8imD4cGa5Ss2fbdJdxTxIOyid0fmmyShRRQY
   7fSBc4WzIEfTqzqIzNcwpfVLpeDOhPS79Fz2BmGlPqt1al8SmMiIiMCGD
   USS/xyVccneo+/ur7z10owG6YVyyoWBrdnh8Vkj9b/XHzo6z4UEOrUEL+
   U=;
X-CSE-ConnectionGUID: dSycorohSHmqwTa4HD5ipw==
X-CSE-MsgGUID: fNWm26CRTVGAw7SKwXWKbw==
Received: from unknown (HELO APZA003TMD.corpnet.asus) ([172.22.47.61])
  by ms.asus.com with ESMTP; 11 Dec 2026 15:21:06 +0800
Received: from APZA005TMD.corpnet.asus (172.22.47.65) by
 APZA003TMD.corpnet.asus (172.22.47.61) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 11 Dec 2026 15:21:04 +0800
Received: from APZA005TMD.corpnet.asus ([172.22.47.65]) by
 APZA005TMD.corpnet.asus ([172.22.47.65]) with mapi id 15.02.2562.058; Fri, 11
 Dec 2026 15:21:04 +0800
From: =?utf-8?B?Q2hsb2UgQ2hlbijpmbPmgJ3nqY4p?= <Chloe_Chen@asmedia.com.tw>
To: Mika Westerberg <mika.westerberg@linux.intel.com>,
	=?utf-8?B?QWNoaW0gTMO2YmJlcnQ=?= <aloebbert@gmx.de>,
	=?utf-8?B?WWQgVHNlbmco5pu+6KOV6YGUKQ==?= <Yd_Tseng@asmedia.com.tw>
CC: Jiayi Li <lijiayi@kylinos.cn>, Srinath Janakiraman <vjsrinath@live.com>,
	"linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>, Mika Westerberg
	<westeri@kernel.org>, Andreas Noever <andreas.noever@gmail.com>, "Yehezkel
 Bernat" <YehezkelShB@gmail.com>, Mario Limonciello <superm1@kernel.org>
Subject: RE: thunderbolt: ASM4242 host DP IN not re-added after S3 resume, DP
 tunnel never re-established
Thread-Topic: thunderbolt: ASM4242 host DP IN not re-added after S3 resume, DP
 tunnel never re-established
Thread-Index: AQHdhwbvlq7gKYN4mEm6F+qLGX1QxbdXcCmQ
Date: Fri, 11 Dec 2026 07:21:04 +0000
Message-ID: <168628f8472f4f3a8c47edec310be427@asmedia.com.tw>
References: <CC6P220MB7594715B4C665C693D05AE5059C4482@CC6P220MB759471.NAMP220.PROD.OUTLOOK.COM>
 <hN9_wFK2S7KjTWtlxi8d6Q@gmx.de>
 <b3d7e223-f12c-45c5-8ca0-a6d170a51587@kylinos.cn>
 <AhtXzdDHSnm27aSW957XQA@gmx.de>
 <20261208112607.GF3985361@black.igk.intel.com>
In-Reply-To: <20261208112607.GF3985361@black.igk.intel.com>
Accept-Language: zh-TW, en-US
Content-Language: zh-TW
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-tm-as-product-ver: SMEX-14.0.0.3239-9.1.2019-30374.005
x-tm-as-result: No-10--13.187600-8.000000
x-tmase-matchedrid: aQ4BlmB7XkofHU5fltg9RiyIz3xZbkbDvG4q8vRSLnKbSAeoVIMqMo4Y
	1WPFQTbukb7J4E2ZQTy/uUOv+UR2TsN3/9Nab5pdESXOZXq6MITGOkxYqopOQzIkXXbge1R4RFa
	rK3VpYllYgEKjX99HNYOl1EXNzQUZNXEtX9MPcIX6KF0S1zktZ7RCxp4o76RSK8Ly83vNygKZpg
	ZVNNSXN0ACd2LJBeskmNaOvd5JmXXZqGbiqdEwGKF4nhfuztKaG8BkDVD2+U4FaKrQ8DUHTVdR1
	1QuxVTYq6OXa9K6sylDQziQMU/dRRIModjUeZCSkY9I7o7kkJoXYN+QI0zZMfyOIGI0xdiWlUGw
	+UAYZYL1CnVl22oJ6O5bqUkQKW6W8CsHqdsq1hfQ+sS71+DOCLn27rrAzi/icilEE+Pje887nRP
	0DvgcK3PwYBVpid39A5sjMuzcYBZ5MplrLPgz90QWeZSovgH0Ne21HQKd6llFEdLYT3XzVHrNU2
	uQEZKWbMrSj5Yh6RI=
x-tm-as-user-approved-sender: No
x-tm-as-user-blocked-sender: No
x-tmase-result: 10--13.187600-8.000000
x-tmase-version: SMEX-14.0.0.3239-9.1.2019-30374.005
x-tm-snts-smtp: A63A3F3F47DDD5F41BEF20C8F1F9099D770509545222230A040FF9F44804F9072000:8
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

SGkgYWxsLA0KDQpUaGFuayB5b3UgZm9yIHJlYWNoaW5nIG91dC4gWWQgVHNlbmcoIEFTTWVkaWEg
cmVwcmVzZW50YXRpdmUpIHdvdWxkIGJlIA0KZGlyZWN0bHkgaW52b2x2ZWQgaW4gdGhpcyBkaXNj
dXNzaW9uLCBzbyBJIGhhdmUgYWRkZWQgdGhlbSB0byB0aGlzIHRocmVhZC4NCg0KQmVzdCByZWdh
cmRzLA0KU3p1eWluZw0KDQotLS0tLU9yaWdpbmFsIE1lc3NhZ2UtLS0tLQ0KRnJvbTogTWlrYSBX
ZXN0ZXJiZXJnIDxtaWthLndlc3RlcmJlcmdAbGludXguaW50ZWwuY29tPiANClNlbnQ6IFR1ZXNk
YXksIERlY2VtYmVyIDgsIDIwMjYgNzoyNiBQTQ0KVG86IEFjaGltIEzDtmJiZXJ0IDxhbG9lYmJl
cnRAZ214LmRlPg0KQ2M6IEppYXlpIExpIDxsaWppYXlpQGt5bGlub3MuY24+OyBTcmluYXRoIEph
bmFraXJhbWFuIDx2anNyaW5hdGhAbGl2ZS5jb20+OyBsaW51eC11c2JAdmdlci5rZXJuZWwub3Jn
OyBNaWthIFdlc3RlcmJlcmcgPHdlc3RlcmlAa2VybmVsLm9yZz47IEFuZHJlYXMgTm9ldmVyIDxh
bmRyZWFzLm5vZXZlckBnbWFpbC5jb20+OyBZZWhlemtlbCBCZXJuYXQgPFllaGV6a2VsU2hCQGdt
YWlsLmNvbT47IE1hcmlvIExpbW9uY2llbGxvIDxzdXBlcm0xQGtlcm5lbC5vcmc+OyBDaGxvZSBD
aGVuKOmZs+aAneepjikgPENobG9lX0NoZW5AYXNtZWRpYS5jb20udHc+DQpTdWJqZWN0OiBSZTog
dGh1bmRlcmJvbHQ6IEFTTTQyNDIgaG9zdCBEUCBJTiBub3QgcmUtYWRkZWQgYWZ0ZXIgUzMgcmVz
dW1lLCBEUCB0dW5uZWwgbmV2ZXIgcmUtZXN0YWJsaXNoZWQNCg0KRXh0ZXJuYWwgZW1haWwgOiBF
bnN1cmUgeW91ciBlbWFpbCBpcyBzZWN1cmUgYmVmb3JlIG9wZW5pbmcgbGlua3MgYW5kIGF0dGFj
aG1lbnRzLg0KDQpIaSwNCg0KT24gVHVlLCBEZWMgMDgsIDIwMjYgYXQgMDk6NTc6NTZBTSArMDEw
MCwgQWNoaW0gTMO2YmJlcnQgd3JvdGU6DQo+IEhpLA0KPiANCj4gT24gVHVlc2RheSwgOC4gRGVj
ZW1iZXIgMjAyNiAwMzowOTo1MyBDRVQgSmlheWkgTGkgd3JvdGU6DQo+ID4gSGksDQo+ID4gDQo+
ID4g5ZyoIDIwMjYvMTIvNyAyMDoxMywgQWNoaW0gTMO2YmJlcnQg5YaZ6YGTOg0KPiA+ID4gTWF5
IEkgYXNrOiBob3cgd2FzIHRoZSBBU000MjQyIGZpcm13YXJlIHVwZGF0ZSBzdXBwbGllZCBpbiB5
b3VyIGNhc2U/DQo+ID4gPiAtIHdhcyBpdCBwYXJ0IG9mIGEgQklPUyB1cGRhdGU/DQo+ID4gPiAt
IG9yIHdhcyBpdCBwYXJ0IG9mIGEgZHJpdmVyIHVwZGF0ZT8gSWYgc28sIGZvciB3aGljaCBjb21w
b25lbnQgDQo+ID4gPiAoY2hpcHNldCwgVVNCLCBvciBhbnl0aGluZyBlbHNlKT8NCj4gPiANCj4g
PiBJIGNoZWNrZWQgd2l0aCB0aGUgT0VNLiBUaGV5IGdvdCB0aGUgQVNNNDI0MiBmaXJtd2FyZSBm
cm9tIHRoZWlyIA0KPiA+IGRpc3RyaWJ1dG9yIGFzIGEgc3RhbmRhbG9uZSBpbWFnZSAoTlZNIDIw
MDAxMi4yNTA4MTEpIGFuZCBmbGFzaGVkIGl0IA0KPiA+IGRpcmVjdGx5IHVzaW5nIGEgaGFyZHdh
cmUgcHJvZ3JhbW1lci4NCj4gPiANCj4gPiBCZXN0IHJlZ2FyZHMsDQo+ID4gSmlheWkNCj4gDQo+
IG1hbnkgdGhhbmtzIGZvciB0aGUgaW5mbyBhbmQgZm9yIGNoZWNraW5nIHdpdGggdGhlIE9FTS4N
Cg0KQWRkaW5nIEFTTWVkaWEgcmVwcmVzZW50YXRpdmUgKFN6dXlpbmcgQ2hlbikgaW4gY2FzZSB0
aGVyZSBpcyBhbiB1cGRhdGUgYXZhaWxhYmxlIGZvciBPRU1zIChhbmQgdGhlbiBpdCB3b3VsZCBh
bGxvdyB1cyB0byBrZWVwIHRoZSBleGlzdGluZyBiZWhhdmlvdXIgb2YgcmVhY3Rpbmcgb25seSBv
biB0aGUgRFAgSU4gcGx1ZyBldmVudHMpLg0KDQo8cD48L3A+DQo=
