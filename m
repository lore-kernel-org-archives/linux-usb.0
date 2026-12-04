Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383134;
	b=yBEjdcjY6c0bXSYM6Fe0A1od+o7BKXkwN7EfVGzvBRxILEdewzdD8QLyePRku7hq371J
	 nHqXBidVbtmfxPdykpTlUjE22qd+qb5wTgkToJeH2P0CxrZGzKFnHScTWHtVhrJi5aEBG
	 aONf96+2bBLWiCf3jvJPccUP+ZD3xrIl7GFY4YVaGAaaV+gik94z/RjBHgu6pWpTEQ1CV
	 E5qdcPIeblduV2NCLN062mYdDLPvIsStv8+m/dpWyVNRMfaFr1EPs4i4RJDqWjecgisgn
	 gGN7nIrpQ1NIyyHmevrgNXzJ/5dTg6yrAi0GJkEQvzNNs6QCp/FNnksSaR24pfU2cVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383134;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Content-Type:Date:
	 Message-ID;
	bh=HBJZ3DdGPcKv9/z1O8mIL0HCYR3h5+tb6UhdzOkpuSs=;
	b=ZM9O0EwO2uUYnbFcaJBGfBjqLzsCbDXy1aXbLYjPIr3zczzVw4v6MWp5jrKkEr84VT4M
	 tn2UUTWpIj+oPJduK+owUfX2DvzBYOgfOzOPsFlDyvP4fzKNisTQqvvWx+Bk92Qjvgr92
	 9joU8mAWBJBqKXi9HTbZUhreyB0yO8XUuZxniREB5qMRHZL6lAXnX26PeCGlbxf0o5IZc
	 wpBXprjd06cZELOU9cSAAPswu3jqmMEnotjjFtD13XbcmIhGpxeQ5JFykb379lZ2FR1YN
	 qMw1hylZUHohFeP1Cpj1NesslSvD/BwO23vIn5YyU5GRGcAmBDyOs1pXhKg5t3g5eSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FcoIekRp;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BF98606A332
	for <linux-usb@vger.kernel.org>; Fri,  4 Dec 2026 11:18:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BF98606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FcoIekRp
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so1390214c88.1
        for <linux-usb@vger.kernel.org>; Fri, 04 Dec 2026 03:18:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796383133; x=1796987933; darn=vger.kernel.org;
        h=message-id:date:content-type:references:in-reply-to:subject:cc:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=HBJZ3DdGPcKv9/z1O8mIL0HCYR3h5+tb6UhdzOkpuSs=;
        b=FcoIekRpbc9FWL+bi/mSCjmsX4wBBox06ZoUW6B8cpx9ZLotWB4Qhw/S2xoGMidkPW
         XxCenFqlf4Y1+bb9m7s9ubSVgkwBSrJhk+ng2xYl5nf5I8YFX2pUmuQCPFhosAQfzGVz
         AlaQ4PUVqoeeOyIJpXQasuTaJ6lmIfcSx3wwHb89m8G28C1x2FkU+LtqmKjoxhvF/8Ae
         IMfZjKT2vo11LtNfa3qJAh0UIxquxA5PY6l0vQh3OjH4MZ1XxW17hhbXDqrXkKuJWbRs
         hnbRn1oTONXe1gXt15z5gGU3PD9nEt85hKyQJD+HRM1t3pKf08ecgJDove2IHh6gyaif
         XfTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383133; x=1796987933;
        h=message-id:date:content-type:references:in-reply-to:subject:cc:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=HBJZ3DdGPcKv9/z1O8mIL0HCYR3h5+tb6UhdzOkpuSs=;
        b=ClqX3GRs1BIUCfbFWd10wZARhvk3v3EtDy+zVrHA4FvrrcRYhPtCQZgidDzfKKEgPX
         kqXDsEXGW+Fd1D3Go4mBromQqzdEzOCFsxYWPn7WrqIwoEqBO2y4NR6ci26Pj/Y1Phqt
         2bRNayGN9z6tIS8ubfw/PNarcte3HRoLaA2Fd7f2BH6LzHIecf9s7A3kHTLNM1kZR2rj
         VI7q5P4dv+mRmLSriImdFWkcwCIMWCiYpKLbIfoho/a/T7k5w/1ZcY1czTn8tCRoQsuh
         dCp2vOuDDKoJ+A2u0FTqMpsyGZ4mfuDr44YOLlhSloNpgh2mJvqx0mcrU293A4SSm1Yc
         oTVQ==
X-Forwarded-Encrypted: i=1; AL+hErGpmijj0BDgydoCQrNzNYk+mbt/Zy0dt9gV9PoNlChqyFgZyixme3mKkM0bduxDv8xyAo0y9surtVo=@vger.kernel.org
X-Gm-Message-State: APuU4Z8sUqG9x+s4eYsF1prQsPpvHXxH7nXNLwh4oyjo9MmFc7zNS4Ov
	9ArksbkrUm6cUqAL2yrS3wP+RF1GyCB7yCzBlDEnf/Fa1ELpj7/76gWjMaPhJ32bivvgYp9Q
X-Gm-Gg: AZFdTZcnQPorX+4YZ5P6Eow7+vx6q1bSzx+2Xw6KeK41Ha8xZ1ynYb4cfu7s7sc0jU2
	FTDuGQsj4JftL+0CrCpaBcdUWH6sONDuz/PaO6Szuv/NU+U5bjmiFwecvc7WKTp9CexwQh7XWgb
	X7Kks7B19/NBf/eE1gcB2fV9RzVKcyk6tDMPReAfCTYsdHDhFZzP7mcyE5Sa04V3VPRDB7BxOGE
	91XO2gz7sm/TkjQQuC/1YFQY380rJZqgXwpK8u9eVbROot5eV54rFWFxdLo5BxlLH9AjrlboPvu
	1hEXGptmlsNaMQ/sKfCamMxxi0jSTEmEbWFh+DWeIHBv9lNY7G0UbnKkxb+IrObKUZeuFDoUgfQ
	H3KhuMda2VUG++EqMULBuhx3ZHA3zmOfAdw9QjvorrqaKAumAmkB2zNg5G54eYaXAfQBcAeFqpL
	NzemAtZsKYPBouT+Ppo84u4NZea8jIe7qZSrWsGu1R01SM9CPPv5guMuhrl2oHFvyF5CcVJEveR
	lmpjU6AQKNXboGX56s8Ppg2LdSwGuVW0c7xv6UvufuWf77Q6SIVrM+KYdLBKZWqsBy8KYJtADos
	2LHeYxxATdC00SAVVM8lOIu9No2HE/IdzRFUsg831L+twQ1GLiViyOrKok0F8JuSHW7Mud43ZNs
	ZQlpbZq4fR2QsnCgOQxszgIp5HpeZiTeCq24GC9QV0+VwSkWqnW5te/D1NQrN
X-Received: by 2002:a05:7022:b1d0:10b0:141:5281:8a41 with SMTP id a92af1059eb24-1b5d70c4758mr1597499c88.9.1796383133157;
        Fri, 04 Dec 2026 03:18:53 -0800 (PST)
Received: from 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa ([2400:2410:bf75:9000:c54f:a0e0:45c9:4914])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d644171bsm6607939c88.7.2026.12.04.03.18.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:18:51 -0800 (PST)
From: Ilia Snezhkov <iasnezhkov@gmail.com>
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>
Cc: gregkh@linuxfoundation.org, hdegoede@redhat.com, sven@kernel.org,
 j@jannau.net, Thinh.Nguyen@synopsys.com, asahi@lists.linux.dev,
 linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 2/2] usb: roles: serialize registered checks and
 unregister under sw->lock
In-Reply-To: <axKRdxbxbLXY5ytH@black.igk.intel.com>
References: <20261130154304.90482-1-iasnezhkov@gmail.com>
 <20261130154304.90482-3-iasnezhkov@gmail.com>
 <axKRdxbxbLXY5ytH@black.igk.intel.com>
Content-Type: text/plain; charset=UTF-8
Date: Fri, 04 Dec 2026 20:18:13 +0900
Message-ID: <179638309350.28131.17575846917506392240@gmail.com>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list

Hi Heikki,

On Fri, Dec 04, 2026 at 11:09:59AM +0100, Heikki Krogerus wrote:
> Sorry, I failed to notice this before, but with guard(mutex) you can
> avoid adding the label.

Thanks for the review. While preparing v4, I noticed that Keisuke
Tsukuda's earlier series fixing the same race was already applied to
usb-testing as:

  2480026d552e ("usb: dwc3: apple: unregister role switch before taking lock")
  3fa9acc765d2 ("usb: roles: wait for callbacks on unregister")

I am dropping this duplicate series. If you would still like a
follow-up patch on top of usb-testing converting
usb_role_switch_{set,get}_role() to guard(mutex) and documenting the
lock-ordering contract on usb_role_switch_unregister(), I am happy to
send one.

Best regards,
Ilia
