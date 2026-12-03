Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796294350;
	b=SmW+M6DXACl1nCr49Kq7HqEVv7JUVNbTCsxxV84g1PHdKF+BIjWFcHpgeJyFc/b5/he2
	 bhwo3nMQ7HUyG8Nma76EzZrAnEUO8Bf2aWekA64x1DrVb26PYQaoZpTC9mKpZcNm1k9Rz
	 68QOpbuUtAQbxUPPnYJpPzApoVf0u32/M1qwvbYwV2KsnefGliETnEUbGGnSPqifqCuQ5
	 ON9iHwsXa0P1yCIZN35/jd6Jwc7+waB98cA3bsjXqZxmKln05CBL1NcdQRBO5+1G0XbId
	 Dw7kv3H92iZ3JMO7Sk5NC//MKtO2IsgvtjRXHlTkfK5su/IFWN1N64hZmWKpBUsBJDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796294350;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=RJoBYIIR6VwWTI6kTwQPS8Ck6AAKx1wxKTcph0RXD/8=;
	b=wDRTM4ZLwZkeiUXOZ4ohre48L08mu1nYs6DrQ0+W2AnLSply5fpjCI1KgnJk7hxkqZWP
	 a8yFEiXPNz3gfqs59U76kmtqPc2/eomGEpgg92v53C073xyfeXqBEsKbskImnmskTmlOs
	 ZwrSfVNhc7k9goeoUMcw56c59jJE+GxfscmhoS9tXGrOCqiLPyEXxU/hR8C3Q+aur61gG
	 XK8728nCDqbs9dIuWKpyZVT//dHWUZm3jJJzwP7SoS80HHUMdAb9L0pev7jk+idiyH0eR
	 nI5yaciImFW9vySUt1Pb95Mj3eTJLOI2Ysb8jDfCvTl1y0YWz5Iw2ADQnYAFqO5858g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=txn6t6nG;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4D7B606A322
	for <linux-usb@vger.kernel.org>; Thu,  3 Dec 2026 10:39:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4D7B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=txn6t6nG
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4aa5833c263so13471889f8f.2
        for <linux-usb@vger.kernel.org>; Thu, 03 Dec 2026 02:39:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796294348; x=1796899148; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RJoBYIIR6VwWTI6kTwQPS8Ck6AAKx1wxKTcph0RXD/8=;
        b=txn6t6nGMz2ydQGeQgFVwdyEVZ74nKWysJCnc2Zk5Z1BQxwFA99qQ1tFVrFEE49IgK
         DQQCg2Sg98cCKuwlWAzKSw5yLk2ZNZerXHsQSftXeD10tE4ciCBDhB6k+ZZ/BXvGDuYU
         9dEscpmfZk2oE+ItvXf3waCqnr3uk96kDAyS1X22ixS2X3BiXRxMfnxKaiUb5RP2CgkJ
         EiHVCYV+StOT7cavvBULfgjbFtuxCOgjOjDo9MqA/CSK8YKEosXR0A+kc1gP+XTZeS2s
         DkqWT68ieYXE0U5aNygxqu8rtQuzjLkJ8Fv+RfqSEl52mFwM35JVNIvtTA4GtyrDIDRU
         HWDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796294348; x=1796899148;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RJoBYIIR6VwWTI6kTwQPS8Ck6AAKx1wxKTcph0RXD/8=;
        b=v5UI3+DHf/EoTPHpJYyMLBIJrRX3qz2n6Quq+CnxwkMrcUiCbEliEjKsQNCyeNxVV6
         Yjqm1YHUVifGm2XyZa/QE7t8VZpGupIJwhY2Wd8jL56Rvphe9JgaFXBxy6AFDbI0fNoB
         eSw1UeQyigvqsf1GTrcmrlcung/88QFkTlhXIajaSxagPVGPtP8S7wkx+viB2A1QWnWG
         Nd8u5WBZNbyA5a0dDCeWGm2wNDFxRWuJQ7IL0oU/CiLDvToroSU0z3NKJuWjHDyeKr8V
         M+C+SKouhA0hntk/qyxwrNqepJR43cbdOny19l1Nq3Ed7SAC0LAn+rcWQ2H0p2w38biD
         EtxA==
X-Forwarded-Encrypted: i=1; AL+hErFimujUh3O6uWAiY2xddxYKkaFo6nVjaIYSqTqO4XLmzcbds7nrg9o1tHR98ngpESp8PFlBfQ2Q5rQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z8hmO6pAY+BaklTZlPSIE0mso7bUY1bWzkP9bvWjqD1SLRFEqoO
	Y/tMs7Wn1UAUgEaiIZ8fk9rGPJPX3n/u+LnWymM1xJKBe4dPBIiZQFQt
X-Gm-Gg: AZFdTZcOjGYOUTo2mZWsKYGOhCl1RvDkhqqoIEsuGOrU2GyHkh4g5vq49yZuvmuPruA
	PXDlJZploUkhz66dvCxsKDX5anPjztumb+42XqhMTfJ0uhsrERE4Hw1RBa0ILl0I8rzpacqjovt
	mhvg8nyWZtM9Jtsnmtv8y4TOSRZUBu0gMeReOst4RnrPwo+mI2H8wrD1co0gRUPHeXAAKLpNLsk
	10NELYNoUDb35juZFQ54U8UeE8wahtL+7EGIZmybKBb4gRmCUlOo2YvqMrlPN5aV4k8KXEUjsCR
	VN+DPFhkWUSb0lz/hSCkb4fYxGh6uuYwPyxRv+RQKVYH/YnbV+V5TaNESQzL+sXs1RNwE8zs/OE
	iNOlbXcu9XbyT9woYu3UR+N8wSFpdIazfhc2Dj8JwOYJJWditx9qEcb7gGqJAlhJ8lCocntX8t8
	T6CqMJZ/bulIptg5MBvT7kwMx7wS3LMBg2fjB8/fwcOEuF2p+YGthNdDS51hlN/h0PO/lA7ldu2
	1PZBrW4kyGmjN/Jxl4zMHp1cIVcQML7lYsJ46VfV6YjkaoLoOHBYRaMHbuV0u8R/S8yRErNjyTT
	pRLjR9FDCzm8GVh2BlrdW6taXJ0pOFsZ7KtJ
X-Received: by 2002:a05:6000:2881:b0:4a7:1fca:e52e with SMTP id ffacd0b85a97d-4b80908279fmr48564889f8f.50.1796294348125;
        Thu, 03 Dec 2026 02:39:08 -0800 (PST)
Received: from foxbook (bfj60.neoplus.adsl.tpnet.pl. [83.28.47.60])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4cd29a369c1sm8992564f8f.57.2026.12.03.02.39.07
        (version=TLS1_2 cipher=AES128-SHA bits=128/128);
        Thu, 03 Dec 2026 02:39:07 -0800 (PST)
Date: Thu, 3 Dec 2026 11:39:10 +0100
From: Michal Pecio <michal.pecio@gmail.com>
To: Riley Wagner <riwiwa00@gmail.com>
Cc: mathias.nyman@intel.com, linux-usb@vger.kernel.org,
 gregkh@linuxfoundation.org, stable@vger.kernel.org, "Mario Limonciello
 (AMD)" <superm1@kernel.org>, Shyam Sundar S K <Shyam-sundar.S-k@amd.com>
Subject: Re: [PATCH] usb: xhci: pci: do not perform Soft Retry on AMD 500
 series chipset host
Message-ID: <20261203113910.158311b0.michal.pecio@gmail.com>
In-Reply-To: <20261120121357.1e1a0ce4.michal.pecio@gmail.com>
References: <20261117193300.25897-1-riwiwa00@gmail.com>
	<20261120121357.1e1a0ce4.michal.pecio@gmail.com>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

A bit late, but an update from me:

On Fri, 20 Nov 2026 12:13:57 +0100, Michal Pecio wrote:
> What if it's not connected to the root hub? Is this important?

It is, of course, important for full-speed, because Soft Retries are not
performed behind TTs. But at high-speed, hubs make no difference.

> IIRC that's the same HW bug which broke some high-speed Realtek WiFi
> dongle and caused Soft Retry to be disabled in multiple variants of
> Promontory chipsets. I actually obtained that WiFi dongle (long after
> the fact) and reproduced the issue - it happens when a device fails
> the first URB and it gets retried. Most HCs handle this normally, but
> Promontory generates no transfer events and later fails Stop Endpoint
> with Context State Error and the endpoint is "halted".

It's Ralink, not Realtek, for example RT5370.
 
> And I think I have seen similar issues on other ASMedia HCs in case of
> disconnection and repeated retries and endpoint resets. OTOH, in other
> cases this controllers perform retries correctly.

Affects all three Gen-2 and Gen-2x2 HCs I tried, but not the Gen-1
ASM1042. Newer Gen-2x2 AMD chipsets are likely affected too, I guess.

But the problem is something else than just "the first URB on the
endpoint". I have a reproducible case (full-speed bulk, no TT) where
multiple URBs complete and then Soft Retry produces no event.

The bug must be something else, maybe "no event if the retry fails".
That would be hard to deal with. I have no better solution for now.

> > diff --git a/drivers/usb/host/xhci-pci.c b/drivers/usb/host/xhci-pci.c
> > --- a/drivers/usb/host/xhci-pci.c
> > +++ b/drivers/usb/host/xhci-pci.c
> > @@ -88,6 +88,7 @@
> >  #define PCI_DEVICE_ID_AMD_PROMONTORYA_3			0x43ba
> >  #define PCI_DEVICE_ID_AMD_PROMONTORYA_2			0x43bb
> >  #define PCI_DEVICE_ID_AMD_PROMONTORYA_1			0x43bc
> > +#define PCI_DEVICE_ID_AMD_500_SERIES_XHCI		0x43ee  
> 
> I think "PROMONTORY_19" or "PROM19" would be better for consistency
> with other entries (see also: commit 9e896b4a48c4).
> 
> And isn't 1022:43ec another PROM19 ID?
> Does anyone know if 400-series or PROM21 have the same bug?

It's likely that lots of chipsets are affected, so IMO it does make
sense to add more PROM19 IDs or at least use a naming pattern which
readily extends to more IDs in the future.

Or match all by (vendor_id == AMD && subvendor == ASMEDIA), because
that seems to be a pattern with those chipsets.

> Adding some AMD people...

Still interested to hear any thoughts or suggestions.

Regards,
Michal
