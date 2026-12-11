Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796979456;
	b=FenmPcj4e+WGxFqO5AJSBrlOtelz2s3ONyFHhxVlRtynlkCwW1HCfcJ7mqwOl1dknNPx
	 YsM6l4RWvOJvI9MKDaSDTIrdN3eEu2Gd/E8YZYb3Z91XMS1wcAkmNZlqYI7ET6nYB/YEE
	 XE5q/ibbS22N7IpB4bKFJfOqcBIgBXv0LOTDGFLvjn5VEfEKYGKK7HhnWcqxx9W7TbRiR
	 FWtxNZaQYZmM3aygPvjO+egC/DAUlZYw3h6S97cxcuoAhiyZIzNaz6P2oy4MiMK1vX/YX
	 I0zoy9OxCpSEmkep/fXRtEKhUYVm1D/By5w5U8oWMgBUT/7w8hAoxrbz2sdPHtAa57g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796979456;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=BVmIab4jzMvJe0afUlomaCmOT5GKbimD/kcPagzlLd8=;
	b=jy59XX5kl+O9OkJBR+t1i2JR+Q4TJkvP0+nff0xVpVzBa8v2a9NRlDRgGT1IiU9E9U+j
	 bKh0xoAeow/HKYaqy3YPiI2bJTa7kv8OljMXVO9aikN3Yvx2Ud6E+CXK3dncKDu1QAq49
	 CEwiX04M37x6lmf0uudoegw3eullssVHt+u0BHLCqSryQccDBMnn3W5giHcqbHPvfZgrr
	 NBaAEH6O+DhesJwcoMRGlbagZSTBoV7+zabg/xyY9jRDUsJ45Zx7PtalCAHw9o9zP6WMx
	 DQvyqfOmNIyazJgZxYq8Rap2pfA3b0veREkzrKttjtUmr0CtJDbj9C98hUuwZYsYv7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lkiqon0W;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 391AF606A681
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 08:57:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 391AF606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lkiqon0W
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c55410acdb0so106868366b.1
        for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 00:57:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796979454; x=1797584254; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:subject:cc:to:from:date:message-id:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BVmIab4jzMvJe0afUlomaCmOT5GKbimD/kcPagzlLd8=;
        b=Lkiqon0WEgBXYXMBGKtV4HobcyIAMGGnLPYxg/iPQSLU16+2Y4D1w4mytWuhEhO361
         k5j2kHPA1KepPVS6SLUb3qhQ7qviHo0rijV1wCr36KWNrVVHvwwYfFpI/d3yX3iBbs5y
         BCDXL90aO1+pHQ31B83scx/QPlFHIB7TzK9pQ5RdScHqAcoi1JotsAzXKboUwXErZKgt
         9PU8ixORlr957Ya86gtgbZcaqA6J2aTBAelm9qexQNsdSEz/S5h2zlM24skYhR12zbkH
         n+mfmjlz4P0rlz5eaWcMcxUm1HpgAw8mWVU4Yz8FFYJLnXvN6dQW9Lpy1WKJsJV9a9n2
         /YOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796979454; x=1797584254;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:subject:cc:to:from:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BVmIab4jzMvJe0afUlomaCmOT5GKbimD/kcPagzlLd8=;
        b=r90tr3uukQmkrqgrtUxaLonoZPdbMVFbvKZjSlb07hWbZQF1hvofZYQNxSEZAaITEZ
         VKTxU+Qhx89MkJEHgnfCvTsIrhM7f6VrPNtgdWCDd93cqeonG3sm8tNWM9IknkNmknHs
         M2MssOz9lA0A6ySYfE6TtGIADuuLqK0zqlSYEebibK/HjZwk8j61WxmvfZ2KZA0eF5pE
         01ZT06V+VSi9fA3Uv26lqT7Y6M/2pMkSE6Ykl1lSRYQi5Mj9yVH1L9y+cTAH2D8BUG7M
         aYW/ohHYPWuEnv6pMfoFAy0lISx0LNiaj8MCdsYwVyI5vzSxQsLbISlApa0YzB9r+Anw
         4XMw==
X-Forwarded-Encrypted: i=1; AL+hErG+A9ZySedVha/AIRpX52AVISmlZ3/5mimfqG6lashE6kDVHeKCovfB0BDJbOoRRfjizMqM0pxwZYU=@vger.kernel.org
X-Gm-Message-State: APuU4Z+3Pm1pAZIgTYEa35h3LAQQKznuw3Zt522nIq5nW3vdW9p3XSGX
	InPR/GhMoOdCT69+1fyBBox4tnL2d2kEZDnqWuS7HGmktOS0uANWDAeo
X-Gm-Gg: AZFdTZctlF7gQGCtNfhdA6o7EVg9JQRIgOcrBzJgv0BsxJloYaT5F2HQyPrg/9K5mMy
	pFOVAgHwnOkorFRP/sV+DOWUNSDup6wDvbxFXapFub6RQeWVKAiHshU2osmASAT3vJrmxxuzPhO
	UNFFwPy9DOnv1dcAmOeHj56ilKfsHcqi5TpWR50sfdW//C43Qc4LT/2HXKhk6aJvE9RTlbVr7e4
	baIRH4SKk8x74NzYF+CiZo/Stmykar9oYhBBWBYfp06yCYa/pIpjNKN82tC4ILndP2b4j3Fwpla
	hYb/6YDr2IwaQCnApeznyZEfM7BSvbGFGAqaW9Cdz0BAHm5ieaiRHy0srPLhqtZmAdrFgKd/u+g
	+vrdc1EOh6CA3QRDGpDHumlM+CGfWo6Ksr5Hged/f5nH5hSf037IMTjx8lv1vBnzZTvJlQEOz2J
	I1CPB45o1/L8SYlsxPXS7qXs6aaOrNkVMfi5ywS/N2Dgf4eCtG4Sc5t+yLjhIF4NCuthbsWq1SC
	H+AGEGuYe7XUuMvPoQ/VJM0vjia+WIC2Zoc+tXoMf3Sr6rE5jQt2xgrQ0PoMfl1dlgDJvDJi4ug
	vhXAw/RNIqo=
X-Received: by 2002:a17:907:3d44:b0:c55:9359:ee5a with SMTP id a640c23a62f3a-c55d0cc1ec5mr122911866b.4.1796979454391;
        Fri, 11 Dec 2026 00:57:34 -0800 (PST)
Received: from [127.0.0.1] ([188.0.140.52])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0ab160bsm58099866b.64.2026.12.11.00.57.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 00:57:33 -0800 (PST)
Message-ID: <6b1bbafd.b73e685b.f8bfc.dc39@mx.google.com>
Date: Fri, 11 Dec 2026 00:57:33 -0800 (PST)
From: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
To: Neil Armstrong <neil.armstrong@linaro.org>
Cc: Bryan O'Donoghue <bryan.odonoghue@linaro.org>, Heikki Krogerus <heikki.krogerus@linux.intel.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Guenter Roeck <linux@roeck-us.net>, Casey Connolly <casey.connolly@linaro.org>, Dmitry Baryshkov <lumag@kernel.org>, linux-arm-msm@vger.kernel.org, linux-usb@vger.kernel.org
Subject: Re: [PATCH v3 2/3] usb: typec: qcom-pmic-typec: detach the port on probe
In-Reply-To: <20261201-topic-tcpm-qcom-fixes-v3-2-8dca0188915e@linaro.org>
References: <20261201-topic-tcpm-qcom-fixes-v3-0-8dca0188915e@linaro.org> <20261201-topic-tcpm-qcom-fixes-v3-2-8dca0188915e@linaro.org>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Neil,

On a Xiaomi Pad 6 (SM8250, PM8150B), 7.3.8 based kernel, Apple 30W
adapter attached at boot:

Without this patch the adapter's Source_Capabilities arrive while TCPM
still has RX disabled (msg-rx-discarded 20, msg-rx 0). The Soft_Reset
gets no GoodCRC, the two Hard Resets fail, and the port stays at 5V
until replugged. The Hard Resets fail for unrelated reasons, the main
one being that they go out with the Cable Reset frame type. I will send
fixes for that path separately.

With the series applied it negotiates 9V 2.3 s into boot, with no Hard
Reset.

I could not test 3/3 here. With VBUS present, this PMIC powers the board
back on right after power-off, with or without the series, so the
off-state behaviour cannot be observed.

Tested-by: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com> # Xiaomi Pad 6 (SM8250)
