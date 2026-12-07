Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=60.251.196.230
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796622865;
	b=PCdwNfzxRGjhWjMtU7mXMNdtnXRHfPgv2rQoKGF5iZX1/sIshto2t+zRfoaEHQF64V09
	 PICAi7sAkIuovUPrXB8pe+FK94U0JhDwmQnwEuo3heAFlHUp6M3M2BM5SKQOYs/dGrFyb
	 fbdX+ieVEvE9vFTeMmEuDgJ4QuhyPKCso9M2h9CQrVobdg+J0QKBRIU0RLA9s6bsZLj0n
	 U2PRFRJ1nFoB9BkJ6FEyKXQ/243pCxOC51yjms1W+rag9PFTHui3kW4YRz2giAiGYKOGD
	 sM3yGTXqINZ2nS6wj0+TUFtdRNVWEHKzNsqwANIWvoyIWFn+j63PPxogfCO7BZOQJLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796622865;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 Received:Received:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-originating-ip:x-tm-snts-smtp:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-MAIL;
	bh=63nBxfOyXXgQVSzQc8GNZWvjjuAN1WT2u1P8a+m54Ow=;
	b=DogDSZkJayPs8dLFhMM6jH4wVX0ZU9h/Wo3R1enzpdqQ5DXu8+tL42KcnulJ4cDU3e/C
	 1kMD+NS0m+udST6YxpZ/eHu4V6bsiOCHdz/Y/buv3SFAMT/AcSozjEBlrenoyt7S3Uzhg
	 zwQBz0XjC3wQCtG+wwk0UJGmqZNv3jYiK34CwWjb+eGo5PU2v0ela7JI1/dfP06DaGQU3
	 wwadOcq6qbh9DBxNdrxz5qExln96IbjUD6V2Hkj7DhZWBLlR2x6Gqq0sqTDsjCvT4kUm4
	 C2vCkwEEAYpViyHmrbT6qgdzlEelTHqY0yBMudLw4negDhX49s0FYsoOe9JM4Nq5zYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ite.com.tw;
	spf=pass smtp.mailfrom=ite.com.tw;
	dkim=pass header.d=ite.com.tw header.i=@ite.com.tw header.a=rsa-sha256 header.s=dkim header.b="b/J/UYzf";
	arc=none smtp.remote-ip=60.251.196.230
Received: from ironport.ite.com.tw (itemail.ite.com.tw [60.251.196.230])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29BC5606A31D;
	Mon,  7 Dec 2026 05:54:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29BC5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ite.com.tw
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ite.com.tw
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ite.com.tw header.i=@ite.com.tw header.a=rsa-sha256 header.s=dkim header.b=b/J/UYzf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=ite.com.tw; s=dkim;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=63nBxfOyXXgQVSzQc8GNZWvjjuAN1WT2u1P8a+m54Ow=;
  b=b/J/UYzfbkl/Z2u/a5rhxwlBuzgXqnjwZWXb9y1JMlifdFFvS5p2Ort8
   +n0NGM/WEq8wbQSi18DqZC9pJP+J1M5ARPXxKbtoF2oCeVcDrjhfawuqv
   yljagaCI4sTinGKzodnHcezFWrxX7gOELLV6Hta1ZAYXpaMOiNKe7bT2r
   4oX0f09URwfBzFv4M+N8zrria7bmZT3iSlapBfcSOyVCiCzQn/iq+MHl1
   OBp45mTkhQKUBjoJR0uDoX26lOZE+MMUIsgkml3Q1EOBK0jIlQpP8Z3Zq
   K53lA9IyZUSzBSXk214iBhK3INJn/kQV0mWsW71lvrSMaiOu5U+eZxsSo
   A==;
X-CSE-ConnectionGUID: YAGBJAKjT0al2D4AETvqFg==
X-CSE-MsgGUID: sso26p4EThi5RHLXApjjFg==
Received: from unknown (HELO mse.ite.com.tw) ([192.168.35.30])
  by ironport.ite.com.tw with ESMTP; 07 Dec 2026 13:54:13 +0800
Received: from hscmail1.internal.ite.com.tw (HSCMAIL1.internal.ite.com.tw [192.168.35.58])
	by mse.ite.com.tw with ESMTP id 6B75s7AJ092852;
	Mon, 7 Dec 2026 13:54:07 +0800 (+08)
	(envelope-from amber.kao@ite.com.tw)
Received: from HSCMAIL1.internal.ite.com.tw (192.168.35.58) by
 HSCMAIL1.internal.ite.com.tw (192.168.35.58) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 13:54:07 +0800
Received: from HSCMAIL1.internal.ite.com.tw ([fe80::d4ad:7d1f:bb56:79ee]) by
 HSCMAIL1.internal.ite.com.tw ([fe80::d4ad:7d1f:bb56:79ee%6]) with mapi id
 15.02.2562.057; Mon, 7 Dec 2026 13:54:07 +0800
From: <amber.kao@ite.com.tw>
To: <krzk@kernel.org>, <ite_pd@ite.com.tw>
CC: <jeson.yang@ite.com.tw>, <Yaode.Fang@ite.com.tw>,
        <gregkh@linuxfoundation.org>, <robh@kernel.org>, <krzk+dt@kernel.org>,
        <conor+dt@kernel.org>, <heikki.krogerus@linux.intel.com>,
        <linux-usb@vger.kernel.org>, <devicetree@vger.kernel.org>,
        <linux-kernel@vger.kernel.org>
Subject: RE: [PATCH v4 3/4] dt-bindings: usb: ite,it8851: Add Amber Kao as
 maintainer
Thread-Topic: [PATCH v4 3/4] dt-bindings: usb: ite,it8851: Add Amber Kao as
 maintainer
Thread-Index: AQHdg7saoql2UnWngEOLXhnaxrFnNbdQdhGAgACXRwA=
Date: Mon, 7 Dec 2026 05:54:07 +0000
Message-ID: <d7a9f35204834949a761b4b3fa3af3f7@ite.com.tw>
References: <20261204-ucsi-itepd-it527x-v4-0-0aa4ee23c790@ite.com.tw>
 <20261204-ucsi-itepd-it527x-v4-3-0aa4ee23c790@ite.com.tw>
 <20261207-bouncy-prodigious-lynx-fd5661@quoll>
In-Reply-To: <20261207-bouncy-prodigious-lynx-fd5661@quoll>
Accept-Language: en-US
Content-Language: zh-TW
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-tm-snts-smtp: AD0BB79F28F0EFB04C8912BEFD2173BC51BAA65DD99E1D27CD1F4923BB66D5E22002:8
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
X-MAIL:mse.ite.com.tw 6B75s7AJ092852

SGkgS3J6eXN6dG9mLA0KDQpPbiBGcmksIERlYyAwNCwgMjAyNiwgS3J6eXN6dG9mIEtvemxvd3Nr
aSB3cm90ZToNCj4gT2RkIGVtYWlsLiBEbyB5b3UgcmVhbGx5IGhhdmUgbmFtZWQgaW5ib3ggYW1i
ZXIua2FvIGFuZCBpdGVfcGQ/IFdoeSBub3QNCj4gdXNpbmcgdGhlIGZpcnN0IGhlcmU/DQoNClRo
YW5rcyBmb3IgcG9pbnRpbmcgdGhpcyBvdXQuIFBhdGNoIDQvNCBoYXMgdGhlIHNhbWUgaXNzdWUs
IHNvIEknbGwNCmRyb3AgYm90aCAzLzQgYW5kIDQvNCBmcm9tIHRoaXMgc2VyaWVzIGFuZCBzZW5k
IHRoZW0gc2VwYXJhdGVseSBsYXRlci4NCg0KR3JlZywgcGF0Y2hlcyAxLzQgYW5kIDIvNCBkbyBu
b3QgZGVwZW5kIG9uIHRoZW0sIHNvIHBsZWFzZSBhcHBseSBvbmx5DQoxLzQgYW5kIDIvNCBpZiB0
aGV5IGxvb2sgZmluZSB0byB5b3UuDQoNCkJlc3QgcmVnYXJkcywNCkFtYmVyDQo=
