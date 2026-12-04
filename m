Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.202.87.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796367038;
	b=sJppiwp5Rah2jQOX8TwETi84CfLs/M3GxDvJevR91AZqPWWphHNATJcANqDeAMJymv0Z
	 O4j4/oQ4yT8KzehoDc+kVTrF8+L/Lw26ujHf+I1koGC+xF+aw9n+nFYPLkFtaBIKyHtzg
	 C4BLvoTfTzpyuXJIuqxSAmY/vbUqpcxD3TcRQbDI9FIbZ80RAgXIN9vdO42NXKognyvlB
	 pgFavJf9Te9JdDCeCNSlNTr09+Imsoq6xHWeHIRMx9HqXoxtkVI3DxNCxAgmIz2EiDrBw
	 sGAfgD/2ZVZTJP6VSM5naWOH5CWdC6gGQiWiTIOdEUVXA6J6SbroHohenJPk3d+PG2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796367038;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 Received:Received:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-originating-ip:x-tm-snts-smtp:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-MAIL;
	bh=LkTcDVlcxbK531M7qXcjEzNbDe0mkRSnCCGyXuwsszU=;
	b=BHgtHXMzFxj908GmyEJNZy9l43Hn0HKKuPYIikB3WeIOD6c3VAZ2K2nF1lDu/ZrEUlcu
	 dwzcza+BXTnZHo4+dFKF3ZIqGKu1INIQaDwSWcyPzW1Sm/EOOS0YuhyDyrjnyxwBdKH8U
	 ujPu4nBAYdb15jaZfA1O/CNp0xWWTktHW7c8A33XoPto4fQwsqkIleEX2KemvHbmxxOLh
	 ZrWQqsIXDZVO7sD7/3HOwf9QCk8G+m6a+w4N9rKlc5eNrZlkco5On1xK6HH6QrJ8QGASH
	 Z1zZQyasLK+lKfaL1ocDkqZWwSar8pdTDh5UORQvMEE8xOI2fsIiwSXKVlqza5Bb3uQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ite.com.tw;
	spf=pass smtp.mailfrom=ite.com.tw;
	dkim=pass header.d=ite.com.tw header.i=@ite.com.tw header.a=rsa-sha256 header.s=dkim header.b=k38lYvtK;
	arc=none smtp.remote-ip=210.202.87.179
Received: from ironport.ite.com.tw (unknown [210.202.87.179])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AAF5606A322;
	Fri,  4 Dec 2026 06:50:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AAF5606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ite.com.tw
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ite.com.tw
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ite.com.tw header.i=@ite.com.tw header.a=rsa-sha256 header.s=dkim header.b=k38lYvtK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=ite.com.tw; s=dkim;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=LkTcDVlcxbK531M7qXcjEzNbDe0mkRSnCCGyXuwsszU=;
  b=k38lYvtKFbyUAXAH2Jflk8suK9BRFEl/Of7lZnVmUSuM8m9fppp5n/k4
   HBZBR0d813m+9J5G6tlh3jCXQmaasp/gHK8Z1IbFVhKpFnhImmpfYiL8f
   D3lHOd0gKaSuP9/h/ZH1PwqUYZy4XqfJ7vALsSxTZmI1HxEkWcC+7ydHj
   kum8bxxVX3DNDuI5q8DbxTCoa8ZYSq3oQS38su78aOVSJEW6llIuzj6aP
   5my6USV2EWilZVCURB6OgxQd+O+O1KczLQLx5XsLa8jn7Mc7/7cIMhjLP
   3xVpPL+lnzpHuUVxZqXAKzMsFPoEDdQ2ChelT3pzwMH7KjjONDZodufMq
   Q==;
X-CSE-ConnectionGUID: qFCpQ4gMTEO4L5yMCyq21w==
X-CSE-MsgGUID: dgenMKZjRWCJs+Bd3znsLQ==
Received: from unknown (HELO mse.ite.com.tw) ([192.168.35.30])
  by ironport.ite.com.tw with ESMTP; 04 Dec 2026 14:50:35 +0800
Received: from hscmail1.internal.ite.com.tw (HSCMAIL2.internal.ite.com.tw [192.168.35.41])
	by mse.ite.com.tw with ESMTP id 6B46oX88097682;
	Fri, 4 Dec 2026 14:50:33 +0800 (+08)
	(envelope-from amber.kao@ite.com.tw)
Received: from HSCMAIL1.internal.ite.com.tw (192.168.35.58) by
 HSCMAIL2.internal.ite.com.tw (192.168.35.41) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 14:50:31 +0800
Received: from HSCMAIL1.internal.ite.com.tw ([fe80::d4ad:7d1f:bb56:79ee]) by
 HSCMAIL1.internal.ite.com.tw ([fe80::d4ad:7d1f:bb56:79ee%6]) with mapi id
 15.02.2562.057; Fri, 4 Dec 2026 14:50:31 +0800
From: <amber.kao@ite.com.tw>
To: <gregkh@linuxfoundation.org>, <ite_pd@ite.com.tw>
CC: <jeson.yang@ite.com.tw>, <Yaode.Fang@ite.com.tw>, <robh@kernel.org>,
        <krzk+dt@kernel.org>, <conor+dt@kernel.org>,
        <heikki.krogerus@linux.intel.com>, <linux-usb@vger.kernel.org>,
        <devicetree@vger.kernel.org>, <linux-kernel@vger.kernel.org>
Subject: RE: [PATCH v3 1/2] dt-bindings: usb: ite,it8851: Add IT527x and
 IT885x series support
Thread-Topic: [PATCH v3 1/2] dt-bindings: usb: ite,it8851: Add IT527x and
 IT885x series support
Thread-Index: AQHdTArnDRI6IT0YvkKi8do6dXl+zrdLvmEAgAEf5xA=
Date: Fri, 4 Dec 2026 06:50:31 +0000
Message-ID: <e0a0ff6e847f4b0692e3e95ae7440f9f@ite.com.tw>
References: <20260924-ucsi-itepd-it527x-v3-0-a7392aa087f5@ite.com.tw>
 <20260924-ucsi-itepd-it527x-v3-1-a7392aa087f5@ite.com.tw>
 <2026120343-despair-undercut-6eaf@gregkh>
In-Reply-To: <2026120343-despair-undercut-6eaf@gregkh>
Accept-Language: en-US
Content-Language: zh-TW
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-tm-snts-smtp: 4B04733BAAE721B7D39E6D788710B592815139CEAECBB3196D9E429BDE7B9A162002:8
Content-Type: text/plain; charset="big5"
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
X-MAIL:mse.ite.com.tw 6B46oX88097682

SGkgR3JlZywNCg0KT24gRnJpLCBEZWMgMDQsIDIwMjYgYXQgMDU6MzYgQU0gKzA4MDAsIEdyZWcg
S3JvYWgtSGFydG1hbiB3cm90ZToNCj4gTm8gbG9uZ2VyIGFwcGxpZXMgdG8gbXkgdXNiLXRlc3Rp
bmcgYnJhbmNoLiAgQ2FuIHlvdSByZWJhc2UgYW5kIHJlc2VuZD8NCg0KRG9uZSwgdjQgaXMgcmVi
YXNlZCBvbiB0b3Agb2YgdXNiLXRlc3Rpbmc6DQpodHRwczovL2xvcmUua2VybmVsLm9yZy9saW51
eC11c2IvMjAyNjEyMDQtdWNzaS1pdGVwZC1pdDUyN3gtdjQtMC0wYWE0ZWUyM2M3OTBAaXRlLmNv
bS50dy8NCg0KdjQgYWxzbyBhZGRzIDMvNCBhbmQgNC80LCB3aGljaCBhZGQgbWUgYXMgYmluZGlu
ZyBtYWludGFpbmVyIGFuZCBtb2R1bGUNCmF1dGhvci4gVGhlc2UgZW50cmllcyBhcmUgbm90IHBh
cnQgb2YgdGhlIHY3IHNlcmllcyB5b3UgYXBwbGllZCwgYW5kIEkNCndvdWxkIGxpa2UgdG8gaGF2
ZSB0aGVtIGluIHBsYWNlIHNpbmNlIEkgYW0gbWFpbnRhaW5pbmcgdGhlIGRyaXZlci4NCg0KdGhh
bmtzLA0KDQpCZXN0IHJlZ2FyZHMsDQpBbWJlciBLYW8gsKrgsazVDQpJVEUgVGVjaC5JbmMuDQpU
ZWw6ICs4ODYtMy01Nzk4NjU4ICMyODcxOQ0K
