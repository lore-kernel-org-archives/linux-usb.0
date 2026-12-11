Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.198
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796961205;
	b=Tvnl5CnkjRM7KnDTKBMeZWtI5YDBKZhdbtfLj1961RVCk/joohTeFzQgiwlE1eIdzK+/
	 cJb+bT64xHrW46DXsXcE0y8wZPIWpVuxSkHx1nMlf+9kvdnzWbG78gQmtOu0kvX5XqeE4
	 m5xlVbVYpJcMcchX2h2PC0L22mauYyVn1BBREpF2udzRWXPjm7RDYdkOfCCdvvJ6fiy4R
	 WspCo3P+7CZoo/0B81KUyZKSf4QvCaercg9N2Juc+HfuaJbMRXLTVSVP+C3JEiEdCVbPT
	 sjdHCLNJ7oYvGOQlZtyf+OgsXMWZdJ5MQlTOKGXgcv5edE7XK/l7INAfAw8gsTsKWLg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796961205;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=2AyCSHVx2ddnLHj40Zj2W6bM12GkdmdXLLyH5eUKs9g=;
	b=5cl5JpBAJZZBFDPikqkjo3c04PGe8yc0BlxmfdP4ACdz53I7EbQtNAJb4yXR1G6BVCKy
	 tag9mDZOH0g9eYMeHjeq9zPOdqWNxTMrrCaz2lDPgd3tKZu2BJK/QC0neeDKAx3BhHsu3
	 WL+fgzfSRueZeEV8JzMspeFKNthdQg2L2F8V3UnzbeFhUgZ/jq/4C6B0PGKQEApozNUdy
	 rSNnsvpKTvYHTjZtKBj3z9rR/72H6Fd6OQkKei9Ol+a9R89fXaw6VDmkduBo+l6DYWw+Q
	 B9udt8g8OshRrO7no/9fq70b6yoJR+jJzCxiXMFWfujJkRqZxE2UmzIKVvLsRgEpeTg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W7pghK2U;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.198
Received: from mail-oi2-f6.google.com (mail-oi2-f6.google.com [74.125.231.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94751606A31A
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 03:53:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94751606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W7pghK2U
Received: by mail-oi2-f6.google.com with SMTP id 5614622812f47-550f311b527so299653b6e.1
        for <linux-usb@vger.kernel.org>; Thu, 10 Dec 2026 19:53:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796961203; cv=none;
        d=google.com; s=arc-20260327;
        b=ihcdlrWcM2EWTh2yE2PIecdSqHGJJylx63vwg07S5dcqZeKph+lRP6YErj2gvpHZ8i
         IHuL/lyo9+ESWVPYsSBq/u/JHpVyBeM7R+y6EnxxfTegiiphGMG1ljK/RknRIKFJcDw+
         HLOd3CP+NqZZ8OQ6H5BKJBoaYgomTWV3jFGEv1EN8mxr5Ykf7r1u0EzKlIGSng8pPo4E
         6lQp+E2uG+GE/1z0OOVJM59Z72BxnFlfSvELA/GE2tmiDQIRuOLFuob+Qoa+hbxkcBlZ
         JrBuG7mfqyC5FHGWg2NoB4f5XLE3+50NLZ/soj08BfBOrJmIhFBtQ8ENdkgq6U0l/GRB
         X37Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=2AyCSHVx2ddnLHj40Zj2W6bM12GkdmdXLLyH5eUKs9g=;
        fh=w49t2nCwmDyZo7ayyOXj98Fjjm8LsydFXbVxedTSF5E=;
        b=fNYT2KZfKxgaSZKqIoV5pw860duHjYASPj5fBKciJSaevPTkTponjgaB91FNNWvi/F
         Dumbqaq3Cfql/ywGloegvLoRnj6jLfd4pTh7byQftEukqeb74ctq2Mwg7a+QELQinb4H
         xm98Q4QODcgqVVZ96uRwYIAS0lK41/b01aGw74sn+cfXI3mh2AFqCuxgo4svfFpi8U0g
         qTbfT9tsM93k6FOLyNWzE4pjSct3Esi0IO435QNuj2agWDl9p5gjNbCdfBpJ+OUQ3Jhl
         upifzgdh+Qj42EtdWGxgdIUsPIHP2z1k6WtIkOOW2lVynw0YltSrHMk2yml/vmue8NXy
         C3OQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796961203; x=1797566003; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2AyCSHVx2ddnLHj40Zj2W6bM12GkdmdXLLyH5eUKs9g=;
        b=W7pghK2UpYl2JTRcN3RHdYKaISXzh1k/fMVjUPGUUm9Yjif40A6SLAxWH6BhaxTjtE
         RQNSvV12hk05Zj9IRyO3wbtB/p2TPIp8fQ0Mb3XHqG7PNV6tIODRIkZvKze0iFCgGQo8
         +2o/Q/jVCKCnKF+xXM1+al6VFBpkFH2VdrgcyIwdA29jOHN0p4v7UnpzvQaxYMcNvwW2
         5eJXdNA0SQCPcuCDrHNum2fBPoKZf9utP6YHz0s86nRFbfE6pEhgynxlTRvxZ6ZyaSd1
         KUSG+y1zaAlvlh1QPg5vqDkCT7sQlqga0gNrjoIYY1gBzsCF82NZhvA1p5V5lh7laMwZ
         MQ3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796961203; x=1797566003;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=2AyCSHVx2ddnLHj40Zj2W6bM12GkdmdXLLyH5eUKs9g=;
        b=122dnUgWjppOAUPTNiyeQTcfb7vVquvwys7n3D59e364xQtvwc1B8W+sf1jpl0w0jn
         aJvDElWp042uJvMNXj47nps9rjKdqO3YWBfkYQSNrcKDyBQ3SdxfjZOftKIi+fPaC2yJ
         P+ob9rvWR8oZIIYQCkeaDJ5Oc+Nu4YKR3yn0TQ/i4IOnLLYe8slgn6P62Yii409DiHr7
         m41vtoDPxpkYLnRgthQZiNuqH19wLNeJymrVaYSlRPNNjzRSP/1yW/nqsPeRZLYi5hBx
         S7nGKjd3G6340Fp45azXJzuappAq3Dxqfb14GTyzI7YY7XW1LH3lvRu0eZWSoYG183N1
         xhQg==
X-Gm-Message-State: APuU4Z8voKf0oU1YVx0TC//fIPCx5Qnx6YLY3gvQtaSfQGOhWWuOLoXC
	0AZSd0lCdRn8jmR2r2D6TrTpR/sbxiA3NlekiS1X7UCcXOnFKdmJC9fhiZMG7xn07c4hCcGaORH
	GyU2I9sl9bS7TVtxMhhOY1BatJg2bU6w=
X-Gm-Gg: AZFdTZdC58IJvIpkC5FOx99+6hbDCuj1KB7ihvj+n073OHPfMYJfsESBiHlILbFRHCh
	VDVKXCtr3OiffZRW/gojNCV2/kho4fy+V4YwVcpzw51oR50aB7TqSdcz8wdrOej+J3l2ZJUenLd
	urFjAWs1dtJt1Z/rSyBcGJNFZ7L6F4wmv3xOyVselscggQ7qsJ+LFAUIHknGuViBq9LD8AvWHWm
	/SBw6aVm3xQeWw8X5lblx/gJyRsrYGd1ByCYvoEPxHj7kXyishHXzkGaf2cOeG3L+OxF0nIGeP0
	wfSEj+DmTPP29bgYkOdsCel7QWpg9ja1uHT/QkqLgECFJBZXPP6hR8+1p5TZeKo/ehk1Y2aBSj4
	pJy6PlWQQrHAthgjOL8nfFf2DY8JSH9LCXzt8Irunarvk04H7Dn0YDn5BZ+gOcK6qi0xmKbHRYq
	x083DXbNuRfJWqXuDMDpqfP7Zqf7TX/KkSrwhLWcHVLsvpII2fTN8YOF9SoXX3LvwiBHZAvPdeR
	w==
X-Received: by 2002:a05:6808:320c:b0:4c4:d8a0:2773 with SMTP id
 5614622812f47-57fc6307738mr1715267b6e.32.1796961203566; Thu, 10 Dec 2026
 19:53:23 -0800 (PST)
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Hungyu Lin <dennylin0707@gmail.com>
Date: Thu, 10 Dec 2026 19:53:12 -0800
X-Gm-Features: Aa3M54qylm0F2mrwKBBmMPS819ljcr7S8P3IOFVEdRP4MrAHY6gbeNBJy-JdxK8
Message-ID: <CAGEkeHes0BjMV=vz52Q4YXnOS06NKAfh1c-5XyC7Z9N3Hp+_BQ@mail.gmail.com>
Subject: Re: [PATCH 1/2] usb: gadget: configfs: free ext_prop data on property removal
To: dreams200260@gmail.com, gregkh@linuxfoundation.org, nkapron@google.com
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Sun, 29 Nov 2026 22:25:07 +0900, Jaegyun Lee <dreams200260@gmail.com> wrote:
> ext_prop_data_store() allocates the property value with kmemdup() and
> stores it in ext_prop->data (freeing the previous value), but
> ext_prop_drop() only frees ext_prop->name:
>
> [...]

Reviewed-by: Hungyu Lin <dennylin0707@gmail.com>
