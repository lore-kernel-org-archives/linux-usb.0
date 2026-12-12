Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797040839;
	b=uuRDJzjZeXDt9a7XoSyQzbFtxN0UiCrgDGcoHo57bG17eQbbaTEUwIHNmnh/Pg9ClnzR
	 WLju6rh2D/Bc9ScidPupwU//Rg1DR7sIX4srlyrTJymIQUBKd5MAbMXN9/VByLBymoxyc
	 Vr6FoX9DmBiWF57IdqO91Q1kICoEBJL6/KE6tqR3hvMxkMryiyf0W9SNtaJ1Y4npT32mi
	 sYUnX0qC9tGQh333CjHkr8m4Bqh38EXdzOL4kYrj73HQtngkAM5a04SHSYQkyUoJMM1Nl
	 +dqszeXt2JkdRIw0vZk+37JUkxPWSkuI3+63hPPJJVRUo1AuAdPAsoaXDOQve63vf9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797040839;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pQnnlHFMQ5tdTPZKhTPIT3mFZFJZ62VTWCdTxLhlHXM=;
	b=PdLSJVCZdaYyM4v6jMQ5rjZQbujMhK8Xopvfc2M0nS1fHraOmKRAI8fjK8eqHc2VI+tm
	 lkZufk9UOJJTmjsBgQcHwnhQfvfI3DvASbAqWrujKKoRCJD+GJlYJxdESl6cbizGIYG8h
	 yKODfRzX9SZVxjEFU732Lj6Kgn/NNOQngbIxXKi8ovQwLhtNIqpJgs8wTrQ3bA70cP6rt
	 wMJ76WpVUXhWyVLEW1/xKIpHB1kc0s1khLYGEZw4s13xOsHLUVamop6YjMEmAKsPD9e+D
	 3ux7cvd7JO8/stu1Dj4kxeoizr6wVvjTBgQOB+G5KkTQG5haLMrqlpXvz0ZBocbFffw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WGSdmWwp;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80B30606A31D
	for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 02:00:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80B30606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WGSdmWwp
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f0aa5aba4aso1982185ad.0
        for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 18:00:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797040839; x=1797645639; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pQnnlHFMQ5tdTPZKhTPIT3mFZFJZ62VTWCdTxLhlHXM=;
        b=WGSdmWwpMx9m6KmWH3nmtkalvQVA13qudopdJdSSPu0mFC69cNpbQndc7c1ffUQQRA
         Gkuz4d6OiuWsQvkCaFfucA+c1A0JlhdnKHENbf+KT/rB9Z8wHUyo9i8yDBgCD9N1SA4/
         v6wqdSm+ADgYJns3KkBcBtGPZGNvHE/MQjv6khUeryPguwJ++L/bwP1Hnu+2HXBtjwFo
         eRHD/bJaoptpcgMWfRHw4ajOJSpmhHCHAw4UJX54SNi4Da6eKtvDPcfKRX7PBfOlAKDC
         LrIwRYKC5SsT+VLxh6qB/2AWkktnlBzdSyXO/Tkuv2ws1veI9qu0o0/UIW1llfxq7A+v
         uWBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797040839; x=1797645639;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pQnnlHFMQ5tdTPZKhTPIT3mFZFJZ62VTWCdTxLhlHXM=;
        b=n4DDq2Q/NaojLPqKe6hCqgnIxPGcOKRpPZtohhf6IoDWh6lesz6y/nUrDkNSTj4gG1
         iSTtE75VuaQwGWjSXtDX1qHtEYz+SO2h4qsoByaM+zb8lYPRCQiBBBhTluUg1ITOHIiF
         4csCPpTjXVyBnj4ecVXbOWSih26uDCwusTw09UbCiO22Pm9PJ6rpzDv4dd99oAYAAvJs
         OkQaqzD9rYPb3/DyxUVc1q48hZ7NJR1Jcwva7Ih+J/uhKDWCsEj0N5hxc80AL0qgizB4
         PKh8xGyEsg0wraAHkZrx3TsN/n6rpA6nf8oufrwdS1E9aaGTYyi32pWTWwBRH/3kQ5r2
         2UXA==
X-Forwarded-Encrypted: i=1; AL+hErH0IESQxa3/PZHHpHNM+3vRpu6cE4krVp+5cCbAsALyhVAO7jTiXTx1qRYn10qN/h2Oe/ZqjkGRFhQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uH8NvP6EQnPamAKaUKqKhpBrtrB0zeSCLH9H1WVv2TIg0Ju5QQI
	RKSnx/QcWtp1rgBEdF9kvDeYlkU/QVZSZxCCUQzPR2E8uXFyaHb6wYoY
X-Gm-Gg: AZFdTZfmu2mx4bo93wyqnHxN/nlOFHVZ0XTqIkToYo88nUz75txDNcCj9A9RcMxP97u
	iCXcE/3uOHW5jYNeuNC/QPEXPUIwXGLCwsjEPrByXveEt6KiBjeeXSchEK+CM4vtZhXICT89Uz9
	5oES921HqtIZu9/mkgkKOG8ukMsMbraM6qZDC2ed3toBq22qSCGy33arPtFurhY24YDci2RSybL
	/7MyhL1twiRWgPrA6YTMnk0bYEhivlMYC+M1zEjTRm5eIEybsTSrg3h9dOFjxrSI2u6kPjhI8tO
	fYXGDYkFDpFy2+juAfEGMwH/UVfSUBoCtQLieVZZVl7KR3xQYJOCuM2HCmVE8xuXm+0I6NkTRkY
	AuJCubeWZSaJjTFyEe6mCmjzY7HTXSa/MqBFtl2wJKFDY/DQkm0WcONR+j4O/ifQw1hQ0fj+O6S
	xbyXkIs0LXgexsTIpkmi7msFZq+kiM5Y8ky3upL0G+lQyy0YPFXi9Iphz77+DbKuj9z5P2srUI4
	eWSJziWD7ICHPiAS0byw/fL/V5Agt8+xr2haDlZ0CST8NIkUyOm2PSSawam6YbNNagayZMFlrG8
	26kqW6u8hRxln7+qrGp4VdTqYL18JVgS
X-Received: by 2002:a17:90b:3e8d:b0:3b8:adaf:a9cf with SMTP id 98e67ed59e1d1-3b8c955dfa7mr4950035a91.3.1797040838503;
        Fri, 11 Dec 2026 18:00:38 -0800 (PST)
Received: from localhost.localdomain ([240e:36d:b0b:7850::a60])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8b92b9a82sm3770084a91.1.2026.12.11.18.00.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 18:00:37 -0800 (PST)
From: Jianfeng Liu <liujianfeng1994@gmail.com>
To: fshao@chromium.org
Cc: alchark@flipper.net,
	chaoyi.chen@rock-chips.com,
	clamor95@gmail.com,
	devicetree@vger.kernel.org,
	dmitry.baryshkov@oss.qualcomm.com,
	gregkh@linuxfoundation.org,
	linux-arm-msm@vger.kernel.org,
	linux-input@vger.kernel.org,
	linux-usb@vger.kernel.org,
	liujianfeng1994@gmail.com,
	lujianhua000@gmail.com,
	mka@chromium.org,
	rudi@heitbaum.com
Subject: Re: [PATCH 2/4] usb: misc: onboard_usb_dev: Add Xiaomi Elish keyboard MCU support
Date: Sat, 12 Dec 2026 10:00:31 +0800
Message-ID: <20261212020031.798079-1-liujianfeng1994@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <CAC=S1ng-ckoz7bzZ9dmhTedywigfSNVV8FH7FANMfM42Ka5ERA@mail.gmail.com>
References: <CAC=S1ng-ckoz7bzZ9dmhTedywigfSNVV8FH7FANMfM42Ka5ERA@mail.gmail.com>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Fei,

On Thu, 10 Dec 2026 11:20:02 +0800, Fei Shao wrote:
>> +#define VENDOR_ID_XIAOMI_PAD   0x3206
>
>Use VENDOR_ID_XIAOMI instead.

There is already USB_VENDOR_ID_XIAOMI defined in hid-ids.h, and the value
0x2717 is used by Xiaomi[1]. The keyboard MCU is Nanosic WN8031F, and the
vendor id 0x3206 is registered as:
Hongkong Nano IC Technologies Co., Limited[2]. So shall we define the
vendor as VENDOR_ID_NANOSIC?

[1] https://the-sz.com/products/usbid/index.php?v=0x2717
[2] https://the-sz.com/products/usbid/index.php?v=0x3206

Best regards,
Jianfeng
