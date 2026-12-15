Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797344838;
	b=dC16JssJO5802pDx4nyyO6AZoo96yfRPiCXCv+nisSbpGxv4YJvd/6J3AF7CrAl+7lie
	 vVURCo08jNpRbmZEiBLAssht/kM5XBQJfzxDdbIu0KkKsHhJ1kxpTH0Xd1cb7Bx+MBJH5
	 9eW6gaO/WodV26oA+izx1IoC4kvTWCY36vAjCk+qKLXuy8uN2UWbxotGUVT+ZSKvO/UfA
	 v9m91792eHtkUX4TrF2Q4zLB3Vg6TD7iSlN5dfr1F+pIskDhIJqMytR5B0U3WLNQMwhgd
	 ZzYOri0l8vJDAgNOzFCMi9eMkkANQprkVELUHTjholei2pSPatH/S4Z8juWFiZNnzEA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797344838;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=esRMkwJxKodaER636y5/GzUhxctBsrzdztBOaTYo6Qc=;
	b=4VS9H+ZcX9DM0eZjL//1F7XSbbQzh6PpzCcSPjMcywzsAOPZ9dRA1ElPpdWaQVOJuy+M
	 kRkOy1D2NK49nBtUAb9qfHmUx00lfHYJ3I4VJFpiGY7ftINbtlzkMv89DcUABBhnXg8vw
	 4kZPNjdGbnchoDofVN6YY209p9pAhbalYmrUMflqKdUHJ9uKKssnnB+IpXydLNEExqKka
	 gAsxPo07dYCw9K3QdHbqtpoaRfuXnpRyglrcYXcunkFNVPIqXrAyeCHsbQbl2lqDf6U+S
	 FAnHUJ/XrWIoiF+x7dZXTIHzIGYDquOcg5k85oCpZMPGyS3altBZ6zO/i4TFcLfn6Zg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fPBff35H;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.45
Received: from mail-yx1-f45.google.com (mail-yx1-f45.google.com [74.125.224.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C724606A31F
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 14:27:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C724606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fPBff35H
Received: by mail-yx1-f45.google.com with SMTP id 956f58d0204a3-67db763cec7so717107d50.1
        for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 06:27:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797344837; cv=none;
        d=google.com; s=arc-20260327;
        b=gUR/I1l98dvuSxiUc7B9WTaO1fEsDGr7pgDTktbcht5T2iNFAsW7EOOS8M4F5jFRKQ
         7EfPRvFKvvtMM3ARGxXAEsm329HE1E6N8LOHYjVzwNCiwBI9IpUujFtm9t7tSmRT+qEj
         FWMKcp/Wxfny5ZoKzK0KlVtFFRnDeY55Hxx+YTmoP/8LxUSr77z4YcpQex6LYR7hA16b
         g1yyt5Q9dUZLP0rCWSGDLh1q0JwnxvTCT1xXA0z8Jwgj6jP7ZVFLmX7c/ltmmV7OEor2
         SwXUOTObaqHuyxevxEUwUM40oej0v8kn+VZukHNXbCHjMCTJ+y3Vzts55L2CAqrrh1DW
         weTw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=esRMkwJxKodaER636y5/GzUhxctBsrzdztBOaTYo6Qc=;
        fh=Ly3aJG2LNnBX2DZ3HKkzH3naRE9hlWkB0INiQusanZ8=;
        b=Uz7y5N9uTrm0cQUTgsEOFUHHo6dtcfo6S4zmGrg4IDubkJQbTXT8ePQxedPS8Qz6mU
         oqMDKxmQvxPO7Ym30sKbNpkTWx+qvtE+y8uWFEmN3Wzh1XTAWZKx/trQBRUs3WDbk0L2
         gxblI9pxAxc1lwRA3G540tZif4aih2HTfPoSVsGhaOu/Peii3qLvw8qYarcPa1X+N+UN
         w1xt4JyiunBqt+gWvK5GSCMRnvk893D9BAn7fTEnnLsuE4HPiqO+iO6IwpG54RTwpztw
         sLHAxsAa6n0IJ4XUM4AvaQrs7IJdZxtgdbZLgVukxPtmp2Ah5axJaeUgCXiSyMZuaKpu
         piGA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797344837; x=1797949637; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=esRMkwJxKodaER636y5/GzUhxctBsrzdztBOaTYo6Qc=;
        b=fPBff35HXOXhLRVi/YTkS88j+gIBr6sHA0p10jpCMxiBw7N0B3PSwXSyisi13AjyCn
         4RsYNRgkvNkVtffW4+n4gE4twptszOzCCjDgZJz+QtwxPtrOMLkhNgAkpm7CP4xrm6bs
         +CYP5dn4vPopFMNfJMRx/Gnutrpp0bY0TqotKoxPtx5ATH2SM8d2PXb/Y3CSXXvYAg5U
         4vHQsqBFvagbNeWfmvIt+Qm2SXCqj8otNowC4i17V7wvQSdbsEXsXmNMls9DZK54P57u
         mh+ZQOzvdKJ+HfBnB2Xx5DHqD2yFu5GByXuN/X5pkYIsldaErPtGzGLkAeqcR99jC9+R
         hEmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797344837; x=1797949637;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=esRMkwJxKodaER636y5/GzUhxctBsrzdztBOaTYo6Qc=;
        b=L/L+qUoBNP3BvT9VijFEqz/KMirbjm4LsU9V2sdJnVkTV5r+728ykVgp6wcQcaeH6s
         oXtwS6vq6KWpdb6AbUOmj7Bry5+cAo7IrBlgyyU0/fBVL65F2mr+caNHtm9R5HLY4csh
         KmTY0cEAoQbYWNBnhBWaglAfuaTU8NndrHQ54TFoRSvlUmjr64V8dkncH1wOOv1UHCvK
         64Sj+KLd2BmeiHZk/8Bgb0bIXemfWDnRxjv1h6iVRG8CZViuWGr2f+vAssAq+2CaoYE0
         d5DB7MtAotMSK9i6mMl+kIWJerE3ygbFbPlUmeG4HE4Nuv5x3amIhdVczd2FCyXima1C
         heng==
X-Gm-Message-State: AB4q+uF0EQEPnjstDBCXqtjBETBTCXengfPd60yzE4jwHMeWwomKEL06
	COMQ4PKjNyogwIqxeBdW9BndZGa0yZukxzDugcoApbnRbsjIOJmvKBilbw3VLHXEPk7NFwY5/yB
	ThC6BO/ljnEfBBSCdDjOFjp07nFMeFA==
X-Gm-Gg: AZFdTZdxjBtoLFGDviEWPZ17M4V9qn78bGYfbs6KR9/7P+DZxqYVHqZMbggKBeu4f5d
	p3rYyspFXqSbr5IdIgo/AwpMwqruWyuDwQ3If4nMty4UgmbMMqujioPUeWbkKj4Z0enFmU4S+Pw
	p4DQERDsU4Pxit7HieOxCz2Slsjt2w1yLq7CMJzbsSc/7x8zR4cIIErCW+IKaFd8jK5Ym/0blbK
	5JNfRRYNbHfII/+QoniwFY3x+FCP327iNi4jh8kn2vG97phdESZ6XQmALTjcZ/MlimV0rddwYA2
	2sGfZMRVym2t8f6ewFv9hTzhejdMrvvaXnr3u6j0C5fV9scU6AAfGbLQPXaRNxLW+BSmPZO19sP
	bSlUmMB7Z3gaAq3kyTcde7ktcCVEFnJ3Ij6JjbfkQFz1oaC0pJZN8vPxx5Fna1WULfQM/ONjQfC
	ca99zhb6lyZd6F7TpAkFBaRHRrrW46OQURE8a4
X-Received: by 2002:a05:690e:4147:b0:67d:a0e0:1c8 with SMTP id
 956f58d0204a3-68093bf56b4mr818810d50.40.1797344837148; Tue, 15 Dec 2026
 06:27:17 -0800 (PST)
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215-musb-sunxi-unbind-v3-0-b3c338e97f5f@gmail.com>
 <20261215-musb-sunxi-unbind-v3-1-b3c338e97f5f@gmail.com> <sashiko-outbox-270100@kernel.org>
In-Reply-To: <sashiko-outbox-270100@kernel.org>
From: Rajan Yadav <rajanyadav0307@gmail.com>
Date: Tue, 15 Dec 2026 08:27:05 -0600
X-Gm-Features: Aa3M54qZTCVDnJvahOvvx_VRGhQgizU3bq4YFQ4txmdwAD8ZhfCCIMA0RGkvKeQ
Message-ID: <CANxy8yTQMV1n8Qnx4Du-QnsHhxvQQKkeYMsFYvSdqCCoBcfNDQ@mail.gmail.com>
Subject: Re: [PATCH v3 1/3] usb: musb: sunxi: Unregister the generic PHY after
 dropping its reference
To: sashiko-reviews@lists.linux.dev
Cc: linux-usb@vger.kernel.org, linux-sunxi@lists.linux.dev, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Content-Type: text/plain; charset="UTF-8"

> Should the Fixes tag reference 744543c599c4 ("usb: musb: sunxi: Add support
> for the Allwinner sunxi musb controller") instead?

The unbind crash is a regression from 498dbd9aea20. From 6ed05c68cbca
(v4.14) until 498dbd9aea20, sunxi_musb_exit() released the PHY
reference, so unbinding the glue did not hit this use-after-free.
498dbd9aea20 removed that, and a bisect lands on it.

You are right that the probe error path is older: it has had the wrong
order since 744543c599c4. If there is a v4, I will add a second Fixes
tag for it. The maintained stable trees have both commits, so they get
the patch either way.

> Can the usb_phy field now be removed from struct sunxi_glue?

Yes, it is only used in probe now. I kept it so this stable fix stays
small, like the mediatek fix 9e849380e3f8, which also kept its field.
It can be removed in a later cleanup.

Thanks,
Rajan Y.
