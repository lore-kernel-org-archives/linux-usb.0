Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.10.4.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797562722;
	b=RX5AvOWLdcG8T4aQwKZ0DSKHwyQVuZDnG1awsQXIa01Y/tKYzkknsZct8DdL+wpW7Asl
	 3KmxQMy0yoptw3WE5lBdhwFdTzzTOBtnNWl4L5PXgpJCHCGYFXmRsu2DZXccq3UfHMykr
	 vhpfARxIKU1s+r5AGF4oef0RL28TdSkk6ztQ5MFoSKmTV0TRGNY5sVXLL8hoiHkEYTDsM
	 DAfaaUgqr3l64a7723r0SAlu6aGsjFwV6m8BhJljhqH7Yhy3eCudvmIczzTG9bEF2D5Gn
	 RcCfdvA9A9FsaJ3UesjprDVwDD1cTtscklfDMPHvNN1gcBs2+ApAHWQOh/jwRb/NPFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797562722;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 Received:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-originating-ip:x-tm-as-product-ver:x-tm-as-result:
	 x-tmase-matchedrid:x-tm-as-user-approved-sender:
	 x-tm-as-user-blocked-sender:x-tmase-result:x-tmase-version:
	 x-tm-snts-smtp:Content-Type:MIME-Version:Content-Transfer-Encoding;
	bh=UMRZEr6LHUqz2IBHjHXGjd2MsYlXzyL5d+AEUutIUv0=;
	b=pd6WmQ+qaD6IIIza7MR9TUv07yVQuOQbkRGw9ZucyPRLkZBq0AkFgbgJT29YdcS6/GX8
	 mw5xUzIDef/Ad0CpywI8n+gEm2t4HvgAJXsBSepJTBG5e/Jj+TBCmiPcI38+JCyUqj4Qv
	 OxsFTIfNU1MB1V8LTXEN+dAKcv6V3GETYtn0m58ixh6RFZkUrjWgC9G2NZOuXmNAicQBl
	 /gBCkLIZBenEv8on/qgoaOXwAov++Qfkoucd3bHHaTdnLcRpampYk1GqZ1imuxVOBMS8m
	 wqrdhpELlRpSoC3nnJjwDduarKfHgdWBPQopU+OtKpwfPBHE4DTr0e/jpoLUwZapBrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=asmedia.com.tw;
	spf=pass smtp.mailfrom=asmedia.com.tw;
	dkim=pass header.d=asmedia.com.tw header.i=@asmedia.com.tw header.a=rsa-sha256 header.s=asmediacomtw header.b=PWTb7V+v;
	arc=none smtp.remote-ip=103.10.4.13
Received: from ms.asus.com (ms.asus.com [103.10.4.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99C4A606A31D
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 02:58:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99C4A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=asmedia.com.tw
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=asmedia.com.tw
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=asmedia.com.tw header.i=@asmedia.com.tw header.a=rsa-sha256 header.s=asmediacomtw header.b=PWTb7V+v
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=asmedia.com.tw; i=@asmedia.com.tw; q=dns/txt;
  s=asmediacomtw; t=1797562722; x=1829098722;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:mime-version:content-transfer-encoding;
  bh=UMRZEr6LHUqz2IBHjHXGjd2MsYlXzyL5d+AEUutIUv0=;
  b=PWTb7V+vTlHRKJ1b5l6Y24uICvs47P/bdjrpOkHCTTAbNpzhwJ4cyVEf
   tszFb3QvNaheQTVDZibk/DVZ1JfptdBrmftTYm91mVo/VnLaqE+Hn1MVv
   8LBkW2hJLjLSX68+YpS+S+8XMZwwPExvtBFm4361YnkpbI0cz1wrh/l9J
   o=;
X-CSE-ConnectionGUID: ocXDAln/RTq+gGzdGg9uqg==
X-CSE-MsgGUID: LIfDGE7/TYiOkETPKu1o0A==
Received: from unknown (HELO APZA004TMD.corpnet.asus) ([172.22.47.64])
  by ms.asus.com with ESMTP; 18 Dec 2026 10:58:34 +0800
Received: from APZA006TMD.corpnet.asus (172.22.47.66) by
 APZA004TMD.corpnet.asus (172.22.47.64) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 10:58:33 +0800
Received: from APZA006TMD.corpnet.asus ([172.22.47.66]) by
 APZA006TMD.corpnet.asus ([172.22.47.66]) with mapi id 15.02.2562.058; Fri, 18
 Dec 2026 10:58:33 +0800
From: =?utf-8?B?WWQgVHNlbmco5pu+6KOV6YGUKQ==?= <Yd_Tseng@asmedia.com.tw>
To: =?utf-8?B?QWNoaW0gTMO2YmJlcnQ=?= <aloebbert@gmx.de>, Mika Westerberg
	<mika.westerberg@linux.intel.com>
CC: Mika Westerberg <westeri@kernel.org>,
	=?utf-8?B?Q2hsb2UgQ2hlbijpmbPmgJ3nqY4p?= <Chloe_Chen@asmedia.com.tw>, "Jiayi
 Li" <lijiayi@kylinos.cn>, Srinath Janakiraman <vjsrinath@live.com>,
	"linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>, Andreas Noever
	<andreas.noever@gmail.com>, Yehezkel Bernat <YehezkelShB@gmail.com>, "Mario
 Limonciello" <superm1@kernel.org>
Subject: RE: thunderbolt: ASM4242 host DP IN not re-added after S3 resume, DP
 tunnel never re-established
Thread-Topic: thunderbolt: ASM4242 host DP IN not re-added after S3 resume, DP
 tunnel never re-established
Thread-Index: AQHdhwbvlq7gKYN4mEm6F+qLGX1QxbdXcCmQgAABjaD//4QOgIAAmkJQgAS9PACAAs0/gIAAf/8AgAKNiKA=
Date: Fri, 18 Dec 2026 02:58:33 +0000
Message-ID: <34bebbdfbf2844b8bcefd302755d8521@asmedia.com.tw>
References: <CC6P220MB7594715B4C665C693D05AE5059C4482@CC6P220MB759471.NAMP220.PROD.OUTLOOK.COM>
 <beLuSUxrTM60pV6wBPEjcQ@gmx.de> <20261216121653.GM210128@black.igk.intel.com>
 <SV9fj86LTiKH2z8IN0rY0g@gmx.de>
In-Reply-To: <SV9fj86LTiKH2z8IN0rY0g@gmx.de>
Accept-Language: zh-TW, en-US
Content-Language: zh-TW
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-tm-as-product-ver: SMEX-14.0.0.3239-9.1.2019-30388.003
x-tm-as-result: No-10--39.069700-8.000000
x-tmase-matchedrid: 2OGe8x939AIuv++HU7VXr+IW08b6MPHeRBE64K/cQwSRnjfvXVSKt2Y5
	NRUQV4GMBfjOQebUfKDyXKEk6JHmQ2sl1BC8d8yLaR2WlZK2V9IF0MsRym1ypUtzyyTnCIZ1GNQ
	SEHOUA4+U7LnMi+W1nnnStsLRyQ7pGQCD0ahY1zJGo0MCLBRgF5Ue7TeemllVkrya9SdhYrSLBI
	g5xEkMWj3uu3+jOWh8dzodq5RPurqU3zhiQw1xlHMeYG2xUJsECKjcjdyHUsWETXsQEzVLoo1Gx
	yopy+Bw7/Uo8pbGf3VHfxOWR0fluGsOdyTtXGn10RneM2u5ms+VmuhG06IIbdorNiZ3c9zKrW2g
	NCz3oIEF/6guvbJCTbrGyplk8VbHrKjESyNTrMvBcAkkfZSxiE9Xke28M87NWqljB95RRZXNwEH
	RsS7DKk8yTg32dg7vEfhKESYOEO/kFamBlnF7EbS5xiuGrPShY4oSzx+h+U4j1OoQruN2kEfd+c
	HEp3N3SGL+Azo7fl0PP6iSxtcVPW6tWeqXlc8m7cm8IHeDB1ugn19QHAlOzICpIfHsTRJv6Zfz1
	176gNOf+4eLpgrEizveH4a/7sfF0k0ihLss0S1A/F7AHyrQeQB/sYRaexNE+0CUeQUmosGvngkj
	HjojpPe3el8uYlFT28gAxP/Ts6IHvfG6dvIquioRzS+BXVDmmhSzMRC1G9k=
x-tm-as-user-approved-sender: No
x-tm-as-user-blocked-sender: No
x-tmase-result: 10--39.069700-8.000000
x-tmase-version: SMEX-14.0.0.3239-9.1.2019-30388.003
x-tm-snts-smtp: AA266CF1F32B96B6758A23B8DEA03D803A98E939138B73C00A0E5ADD8385D7862000:8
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

SGkgQWNoaW0sDQoNCldlIGhhdmUgbm90aWZpZWQgR2lnYWJ5dGUgcmVnYXJkaW5nIHRoaXMgaXNz
dWUuDQoNClRoYW5rIHlvdSwNCllEDQoNCi0tLS0tT3JpZ2luYWwgTWVzc2FnZS0tLS0tDQpGcm9t
OiBBY2hpbSBMw7ZiYmVydCA8YWxvZWJiZXJ0QGdteC5kZT4gDQpTZW50OiBUaHVyc2RheSwgRGVj
ZW1iZXIgMTcsIDIwMjYgMzo1NSBBTQ0KVG86IE1pa2EgV2VzdGVyYmVyZyA8bWlrYS53ZXN0ZXJi
ZXJnQGxpbnV4LmludGVsLmNvbT4NCkNjOiBNaWthIFdlc3RlcmJlcmcgPHdlc3RlcmlAa2VybmVs
Lm9yZz47IFlkIFRzZW5nKOabvuijlemBlCkgPFlkX1RzZW5nQGFzbWVkaWEuY29tLnR3PjsgQ2hs
b2UgQ2hlbijpmbPmgJ3nqY4pIDxDaGxvZV9DaGVuQGFzbWVkaWEuY29tLnR3PjsgSmlheWkgTGkg
PGxpamlheWlAa3lsaW5vcy5jbj47IFNyaW5hdGggSmFuYWtpcmFtYW4gPHZqc3JpbmF0aEBsaXZl
LmNvbT47IGxpbnV4LXVzYkB2Z2VyLmtlcm5lbC5vcmc7IEFuZHJlYXMgTm9ldmVyIDxhbmRyZWFz
Lm5vZXZlckBnbWFpbC5jb20+OyBZZWhlemtlbCBCZXJuYXQgPFllaGV6a2VsU2hCQGdtYWlsLmNv
bT47IE1hcmlvIExpbW9uY2llbGxvIDxzdXBlcm0xQGtlcm5lbC5vcmc+DQpTdWJqZWN0OiBSZTog
dGh1bmRlcmJvbHQ6IEFTTTQyNDIgaG9zdCBEUCBJTiBub3QgcmUtYWRkZWQgYWZ0ZXIgUzMgcmVz
dW1lLCBEUCB0dW5uZWwgbmV2ZXIgcmUtZXN0YWJsaXNoZWQNCg0KRXh0ZXJuYWwgZW1haWwgOiBF
bnN1cmUgeW91ciBlbWFpbCBpcyBzZWN1cmUgYmVmb3JlIG9wZW5pbmcgbGlua3MgYW5kIGF0dGFj
aG1lbnRzLg0KDQpIaSwNCg0KT24gV2VkbmVzZGF5LCAxNiBEZWNlbWJlciAyMDI2IDEzOjE2OjUz
IENFVCBNaWthIFdlc3RlcmJlcmcgd3JvdGU6DQo+IEhpLA0KPiANCj4gT24gTW9uLCBEZWMgMTQs
IDIwMjYgYXQgMDY6Mjk6NDZQTSArMDEwMCwgQWNoaW0gTMO2YmJlcnQgd3JvdGU6DQo+ID4gSGkg
WWQsIE1pa2EsDQo+ID4gDQo+ID4gT24gRnJpZGF5LCAxMSBEZWNlbWJlciAyMDI2IDEwOjE5OjIz
IENFVCBZZCBUc2VuZyjmm77oo5XpgZQpIHdyb3RlOg0KPiA+ID4gT24gRnJpZGF5LCAxMSBEZWNl
bWJlciAyMDI2IDA4OjU1OjE5IENFVCBNaWthIFdlc3RlcmJlcmcgd3JvdGU6DQo+ID4gPiA+IE9u
IEZyaSwgRGVjIDExLCAyMDI2IGF0IDA3OjMzOjEyQU0gKzAwMDAsIFlkIFRzZW5nKOabvuijlemB
lCkgd3JvdGU6DQo+ID4gPiA+IA0KPiA+ID4gPiBBU01lZGlhIHBlcmlvZGljYWxseSByZWxlYXNl
cyBmb3JtYWwgQVNNNDI0MiBmaXJtd2FyZSwgYWxvbmcgDQo+ID4gPiA+IHdpdGggYSBmaXJtd2Fy
ZSB1cGRhdGUgdG9vbCwgdG8gT0VNIGN1c3RvbWVycyBiYXNlZCBvbiB0aGVpciANCj4gPiA+ID4g
ZmVlZGJhY2suIE9uY2UgdmFsaWRhdGVkIGJ5IHRoZSBPRU0sIHRoZSBmaXJtd2FyZSBpcyBkaXN0
cmlidXRlZCANCj4gPiA+ID4gdG8gZW5kIHVzZXJzIHRocm91Z2ggdGhlIE9FTSdzIG93biBjaGFu
bmVscy4NCj4gPiA+IA0KPiA+ID4gT2theSB0aGFua3MgZm9yIGNvbmZpcm1pbmcuIENhbiB5b3Ug
YWxzbyBjb25maXJtIHRoYXQgdGhlIERQIElOIA0KPiA+ID4gcGx1ZyBldmVudCBpc3N1ZSB3aGVu
IGhvc3Qgcm91dGVyIGlzIGVudW1lcmF0ZWQsIGlzIHJlc29sdmVkIGluIA0KPiA+ID4gdGhlIHJl
Y2VudCBmaXJtd2FyZXMgYXZhaWxhYmxlIHRvIE9FTVM/DQo+ID4gPiANCj4gPiA+IChJJ20gaG9w
aW5nIHdlIGRvbid0IG5lZWQgdG8gYWRkIGFueSBxdWlyayBjb2RlIHRvIHRoZSBrZXJuZWwpIEhp
IA0KPiA+ID4gTWlrYSwNCj4gPiA+IA0KPiA+ID4gWWVzLCBJIGNvbmZpcm1lZCB0aGF0IHRoaXMg
aXNzdWUgaXMgcmVzb2x2ZWQgaW4gZmlybXdhcmUgdmVyc2lvbg0KPiA+ID4gMjAyNjA1MjAgYW5k
IGxhdGVyIHZlcnNpb25zLCBhIGRyaXZlciBwYXRjaCBpcyBub3QgcmVxdWlyZWQuDQo+ID4gDQo+
ID4gTWFueSB0aGFua3MgdG8gTWlrYSBmb3IgcmVhY2hpbmcgb3V0IHRvIEFTTWVkaWEgYW5kIFlk
IGZvciB0aGUgDQo+ID4gY29uZmlybWF0aW9uISBHb29kIHRvIGtub3cgdGhhdCB0aGlzIGlzc3Vl
IGlzIHJlc29sdmVkIHNpbmNlIA0KPiA+IGZpcm13YXJlIHZlcnNpb24gMjAyNjA1MjAuDQo+ID4g
DQo+ID4gVW5mb3J0dW5hdGVseSwgbm90IGFsbCBPRU1zIGFsd2F5cyBkaXN0cmlidXRlIHRoaXMg
ZmlybXdhcmUgdG8gZW5kIHVzZXJzLg0KPiA+IFRvIG15IHVuZGVyc3RhbmRpbmcgdGhlIGZpcm13
YXJlIGlzIHRhaWxvcmVkIHRvIGVhY2ggT0VNIGFuZCBtYXliZSANCj4gPiBldmVuIHRvIGVhY2gg
b2YgdGhlaXIgaGFyZHdhcmUgbW9kZWxzLiBUYWtpbmcgdGhlIGZpcm13YXJlIGZyb20gDQo+ID4g
YW5vdGhlciBPRU0gaXMgbm90IGFuIG9wdGlvbiBhbmQgbWlnaHQgYnJpY2sgdGhlIGJvYXJkLCBv
ciBhdCBsZWFzdCANCj4gPiB0aGUgQVNNNDI0MiBVU0I0IGZhYnJpYywgY29ycmVjdD8NCj4gPiAN
Cj4gPiBJbiBteSBjYXNlIChHaWdhYnl0ZSBYODcwIEFPUlVTIEVMSVRFIFdJRkk3LCBCSU9TIEYx
MyksIHRoZXJlIGlzIG5vDQo+ID4gQVNNNDI0Mg0KPiA+IGZpcm13YXJlIHVwZGF0ZSBvbiB0aGUg
T0VNcyBzdXBwb3J0aW5nIHdlYiBzaXRlLiBJbnN0ZWFkLCB0aGVyZSBpcyBhIGhpbnQ6DQo+ID4g
DQo+ID4gIkR1ZSB0byBkaWZmZXJlbnQgTGludXggc3VwcG9ydCBjb25kaXRpb24gcHJvdmlkZWQg
YnkgY2hpcHNldCANCj4gPiB2ZW5kb3JzLCBwbGVhc2UgZG93bmxvYWQgTGludXggZHJpdmVyIGZy
b20gY2hpcHNldCB2ZW5kb3JzJyB3ZWJzaXRlIA0KPiA+IG9yIDNyZCBwYXJ0eSB3ZWJzaXRlLiIN
Cj4gPiANCj4gPiBJIGNvbnRhY3QgdGhlIE9FTSBhbmQgYWxzbyBub3RpY2VkIHRoYXQgR2lnYWJ5
dGUgaGFzIGEgdmVuZG9yIA0KPiA+IGFjY291bnQgb24gTFZGUyAoTGludXggVmVuZG9yIEZpcm13
YXJlIFNlcnZpY2UpLCAgYnV0IHdpdGggbm8gDQo+ID4gcmVsZXZhbnQgdXBkYXRlcyB0aWxsIG5v
dy4NCj4gPiANCj4gPiBJIGFncmVlIHdpdGggTWlrYSB0aGF0IHRoZSBiZXN0IHNvbHV0aW9uIHdv
dWxkIGJlIHRoZSBBU000MjQyIA0KPiA+IGZpcm13YXJlIHVwZGF0ZSwgaWYgYXZhaWxhYmxlLCBp
bnN0ZWFkIG9mIGFkZGluZyBxdWlya3MgY29kZSB0byB0aGUgDQo+ID4ga2VybmVsLiBBbnkgYWR2
aWNlIHdvdWxkIGJlIGdyZWF0bHkgYXBwcmVjaWF0ZWQuDQo+IA0KPiBEaWQgeW91IGdldCBhbnkg
cmVwbHkgZnJvbSBHaWdhYnl0ZT8gU29tZXRpbWVzIHRoZXNlIHRha2Ugc29tZSB0aW1lIHRvIA0K
PiBsYW5kIHRvIHRoZSBPRU0gZmlybXdhcmUgYnVuZGxlcy4NCg0KSSBvcGVuZWQgYSB0aWNrZXQg
aW4gdGhlaXIgZVN1cHBvcnQgc3lzdGVtLCBiZWNhdXNlIEkgaGF2ZSBubyBkaXJlY3QgY29udGFj
dC4gDQpJIGdhdmUgbXkgc3lzdGVtIGRldGFpbHMsIGRlc2NyaWJlZCB0aGUgcHJvYmxlbSBhbmQg
dGhhdCBBU01lZGlhIGNvbmZpcm1lZCBpdCBpcyBhbHJlYWR5IGZpeGVkICBpbiBmaXJtd2FyZSB2
ZXJzaW9uID49MjAyNjA1MjAuIEZpbmFsbHkgSSBhc2tlZCBpZiB0aGVyZSBhcmUgYW55IHBsYW5z
IHRvIHByb3ZpZGUgYSB2YWxpZGF0ZWQgQVNNNDI0MiBmaXJtd2FyZSB1cGRhdGUgZm9yIHRoZWly
IGJvYXJkLg0KDQpObyByZXBseSB5ZXQgYmVjYXVzZSBJIGp1c3Qgc2VudCBpdCB0aGlzIG1vcm5p
bmcgQ0VUIHRpbWUuIFNvcnJ5IGJ1dCBJIHdhcyB0b28gYnVzeSBhbmQgbWlnaHQgZXZlbiBiZSBt
b3JlIHNvb24gYXMgdGhlIHllYXIgcnVzaGVzIHRvIGl0J3MgZW5kLg0KDQoNCg0KDQo8cD48L3A+
DQo9PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09
PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09
PT0NClRoaXMgZW1haWwgYW5kIGFueSBhdHRhY2htZW50cyB0byBpdCBjb250YWluIGNvbmZpZGVu
dGlhbCBpbmZvcm1hdGlvbiBhbmQgYXJlIGludGVuZGVkIHNvbGVseSBmb3IgdGhlIHVzZSBvZiB0
aGUgaW5kaXZpZHVhbCB0byB3aG9tIGl0IA0KaXMgYWRkcmVzc2VkLklmIHlvdSBhcmUgbm90IHRo
ZSBpbnRlbmRlZCByZWNpcGllbnQgb3IgcmVjZWl2ZSBpdCBhY2NpZGVudGFsbHksIHBsZWFzZSBp
bW1lZGlhdGVseSBub3RpZnkgdGhlIHNlbmRlciBieSBlLW1haWwgYW5kIGRlbGV0ZSANCnRoZSBt
ZXNzYWdlIGFuZCBhbnkgYXR0YWNobWVudHMgZnJvbSB5b3VyIGNvbXB1dGVyIHN5c3RlbSwgYW5k
IGRlc3Ryb3kgYWxsIGhhcmQgY29waWVzLiBJZiBhbnksIHBsZWFzZSBiZSBhZHZpc2VkIHRoYXQg
YW55IHVuYXV0aG9yaXplZCANCmRpc2Nsb3N1cmUsIGNvcHlpbmcsIGRpc3RyaWJ1dGlvbiBvciBh
bnkgYWN0aW9uIHRha2VuIG9yIG9taXR0ZWQgaW4gcmVsaWFuY2Ugb24gdGhpcywgaXMgaWxsZWdh
bCBhbmQgcHJvaGliaXRlZC4gRnVydGhlcm1vcmUsIGFueSB2aWV3cyANCm9yIG9waW5pb25zIGV4
cHJlc3NlZCBhcmUgc29sZWx5IHRob3NlIG9mIHRoZSBhdXRob3IgYW5kIGRvIG5vdCByZXByZXNl
bnQgdGhvc2Ugb2YgQVNNZWRpYSBUZWNobm9sb2d5IEluYy4gVGhhbmsgeW91IGZvciB5b3VyIGNv
b3BlcmF0aW9uLg0KPT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09
PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09
PT09PT09PT09PT09Cg==

