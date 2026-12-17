Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797549923;
	b=yIpodiHsFxc7uOnQ2SSU7tl706b7b0H/ggnH3BwuhQyjh1Qtpb8GZKArPx7TtHnUvg6D
	 laNp5jFEGIWpsdUVVNRJPClVBIpkua8EXrYyZWcX2n5nCokwuyNGgdnpGSEA/a8/G7Vv6
	 hDBNyvK7KxvatArcHoN6m6i9kj4C0OjXd+b4o33r2ASU8NW/nwlKDwUCLgYL/uT6JwS1h
	 Uhup246ak+CfLWhce+xGfPVpwGo5rkD9MfcGVjdnC47xF7UDksgrPmgXxvVQoaaRYsll5
	 38QId6HeBsPDBayuXo6wy9GzY/inKircNutNbjVCWdroYGc/sN+5nJ1jApiCTX8e3OQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797549923;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=qpxWNzwx6dn3OlWaAqhBA8sj0TC2FgJUVxmSLU1qzeY=;
	b=bojXa2979aKR/FgI75ubPhYvQZv+HhWYJ7thU2gqlgxaXVl1SyDp6ahtTky/AfsPFu5a
	 X24n7VQUrHXGhGwyL8hvuOUhDDyq46xQRFNKFZHTwAwGIhe5OZCp1+Vpz+2ufDmWri4iV
	 UrQZ8jPk4B/VlLMiIPKs+dEe29eplp02gLfIsDLkTDsipe5C7QXQHM9JYWzA1cRgtwxof
	 ewPSwgwv6iOIwfsbOxKFaQfkuDU4lOwpRFSe96opIFwjm7s+kkPsUEDk9jJXWfPKp3sHM
	 PGqKtXvk+1oNqLmayi8lhck3cwp2hCuQyWv2WHH/FEVZHwhzHWCoMa8XWFjnEXd9IZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Ao2P0XOx;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8E2B606A31D
	for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 23:25:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8E2B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Ao2P0XOx
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bd999df950so10317905e9.3
        for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 15:25:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797549921; x=1798154721; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qpxWNzwx6dn3OlWaAqhBA8sj0TC2FgJUVxmSLU1qzeY=;
        b=Ao2P0XOxwa7NAgxJ3iqapW589ImNK+CobM01CozkbSBURwrbU7jCpaeN1iJWqQH4j1
         +L1AyM1hkLLa0bSrrnBQtk9OKzvKvwyBgP86d3K2kCQvoTociBfa1P5ABQAMVH/ucMwB
         OoKY6nJO2Lbf1mk3s9qAwDiYXuWJM7jNFwn3Oj53NHhAD/MvVQwi1Ld57/CDkaYpOCZY
         HK40Bl8cuOQVEUmgU8a7hPnKXsb90d+F4FN5fdd3YmC96ewrTMCwooDVh6QjPetqAZer
         HcKHaaKoQF1lXnt21IVPeBHM/6IfLosHkUnwowdcVAzzX9G6KyPH9NMkmGzRwElaotK0
         oPJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797549921; x=1798154721;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qpxWNzwx6dn3OlWaAqhBA8sj0TC2FgJUVxmSLU1qzeY=;
        b=JYxwANcxxUhHy/zD4craRbSpAmQHjF06nxzPPJPcj5Ay1UxSwdZEAWyvNh7Z1uBwec
         +xYodXymmfFk1zwkYA6g4Qb8cn1tMhFPfep7mXaJVgzBdeKdIzboSTrv4zoJzOZ4IWig
         az9IR3yVrdcMgidRlXhBWkiW6HLP2Y/GuDw5y5kFLr/V26aXhPBK3Kggn9QYb5b9XswT
         Hjjqlvb3hoaS+dlD95Cfz86mXaUEpfn6rZr7n1UR/pUnCU1ORX/MT48OICGXNxp8DAyB
         oKpPFkz4l7bXMOhJ+WkT/hPVVJ3t8u6/gdV3Y88CJvlb6fTJHiDahztuBaQr/Jh1HTIt
         2rzQ==
X-Forwarded-Encrypted: i=1; AL+hErEChEAxqb6lKAOmKpp2q+LnnfhRcAnkvRRb2OdTGzkvIhsw5Tu2iulNrtorWRNvaezAzCa4bORtvj4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEY06YOcuvyDV89uN9e8XPrs62+GpKSQdjPCFb5u5ZKQPkoa9gV
	v5OKmvqtryxcIfjw4Aoy+dfcKJmXfSnoLPzJYVlLQOnabiuc0GzN/bNO15z1FroFxGM=
X-Gm-Gg: AZFdTZfkJUnCrrsgNn9TIqYcwFlZf+J2GXeD40widRhr5YPicqqB81sBt25MYzshcCh
	0WwEnjKefNaRsPdaI1VfWMf2gxijGQxOR5BBIRdeLmmITvAFTUcieX/CPEDnErrX9lIbNnMpAez
	MPzEmtC04modrJ7FA9Ri34ptHKitvPZrbuZcq3ey5x0udqi9PmO/GUOMceosOUverIpQaP8OMb4
	0Ejw4vDs6Ki5rTx9weCBSWzW203i+e07Fg6LZI3wjlvH0k3kDKGpuQ3sTKQxmcHosCUuQU5gqcw
	JKnvCztUqcOb0hhLhiNx+8npTAh5p4enfwysOBStBy97qzJ9aiCyTL1roiWHnoOyIhmrimRxDRN
	Dkjaus55EiBOPIZzlGgACwwxxsbIoiUTMInRRqeFYBohVAbwbBEfZ2r7qi8eM7PYKu8aDUyst8c
	EODE50TJHpNXbM7l0XLcXNUSoq3RKoTkJuUhM3VS+VYmMKB7l8XrwDNndACs67H9kyQRc6edEHu
	JCBaZm1a+DkBq3i4LcV6xYO4KYY1gNq1Ch2Nnd0tqf10SCV9vbqAe2gvQrJhj9yc3DoEL6P9n/w
	R0+Un+trFfuO/gxnoyKROO2XrO/JjEr3AXkPU23PQdvbkxNZoUN7Hdq9PE0i1CLVpg==
X-Received: by 2002:a05:600c:470d:b0:4bc:2433:520c with SMTP id 5b1f17b1804b1-4bd9e0cc8b4mr58359525e9.25.1797549921011;
        Thu, 17 Dec 2026 15:25:21 -0800 (PST)
Received: from [192.168.0.167] ([109.76.163.176])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ecb42d4648sm4187990f8f.48.2026.12.17.15.25.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 15:25:19 -0800 (PST)
Message-ID: <8f9ec7fd-2580-4237-9aea-b69ec0054751@linaro.org>
Date: Thu, 17 Dec 2026 23:25:19 +0000
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] usb: typec: qcom-pmic-typec: wait for CC debounce in
 get_cc()
To: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
 Neil Armstrong <neil.armstrong@linaro.org>, linux-usb@vger.kernel.org,
 linux-arm-msm@vger.kernel.org
References: <20261217115826.66055-1-vladislav.poplavskiy2004@gmail.com>
 <ddc2c343-78f1-4728-a847-51a14ec2334a@linaro.org>
 <f6a287f5-a924-4051-bf74-275dc1ed97f7@linaro.org>
 <179753245627.66258.7390731142033341851@gmail.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <179753245627.66258.7390731142033341851@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 17/12/2026 18:34, Vladislav Poplavskiy wrote:
>> In fact logically the debounce_cc flag and the workqueue should be
>> unnecessary.
> 
> I dropped both and kept the get_cc() checks from v2. With no charger
> connected, the Xiaomi Pad 6 powered the hub at boot and on two
> replugs, one in each orientation.
> 
> When I unplugged a charger from the tablet, CC_ATTACHED was still
> set. Both TYPEC_DEBOUNCE_DONE and TYPEC_ATTACH_DETACH_STATE were
> clear, so get_cc() reported both pins open and TCPM detached.
> I didn't hit the -EBUSY path.

I'm finding this response a bit hard to parse - it sounds to me like you 
are saying TYPEC_DEBOUNCE_DONE isn't reliable ?

> I also saw an intermittent data role mismatch when plugging the charger
> into the hub. I reproduced it twice in four attempts with the old timer
> in place.

OK right this sounds like a no.

---
bod
