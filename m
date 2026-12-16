Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797463694;
	b=D7wa6FMlcCioa46AVTeqih+qo49yDWfHSijIdqvUXAU/hqUsoKE9FLLlxeANNpMavN/m
	 CZWbLQUUpj02pClNJ+X0tig9SvCb/zKsDGG+g9XRKjn2V0mZNFt0mrs9grH0Kyv8egWJA
	 n+9xxP8IDU1zT3UkxydmbOyiCrPGe9BnzZPudSN/dUbXLNvn39w2ccPQT8zwZGIeWtwbK
	 0lMVce0VL/laFvE9XhDtdGG2YULY6rtroYtR4Z4jOXaHyjCZlQ8gSFVKU+C2dheY+IaHs
	 i59RmIxWjfChxpM6vAAWvnkF9irCbz+uSIF/CZRFZ0QINmfSMTpMWFRdVhxnOGA6lGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797463694;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=x6G9mOzQXCkJWxWnVIE1zVxV9LjQisJv6mH5iFuOadQ=;
	b=Y2yXUWHcKdjns0RXAcFnR5DQzaOu4yTdPNxASCJrMQ2cLy39rbRg1TO4yHnWeQzi0Rkj
	 3dSoPm/TOoV7NfJjF5O+9Ztw/XANgpMIrFI96HxZWyDwXLjNzuPqSpfRydYyXHh9p242t
	 bV+ZTSZDf3b4BdPVbMB1aOxPi2Pza8ZIpy7eLHvl1fbBmsWWXfX42qaYf1tdIQ48TPOjR
	 XascrcBmMZB/4sXyUxmvqq7myWthwn2qBi3V0tRP8jTixsuShrrL/Ls9jFYU7uYiuVVT+
	 72so2I3STkuXTcEjAnZmTWvmju1wnhJT5yFV3L3ErM5999faix8fdSVqnLIvTGGiD4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vXm7NbUf;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EFCB606A320
	for <linux-usb@vger.kernel.org>; Wed, 16 Dec 2026 23:28:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4EFCB606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vXm7NbUf
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso1467735e9.3
        for <linux-usb@vger.kernel.org>; Wed, 16 Dec 2026 15:28:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797463693; x=1798068493; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=x6G9mOzQXCkJWxWnVIE1zVxV9LjQisJv6mH5iFuOadQ=;
        b=vXm7NbUfzhoQiTQtE3nQgwEatmFafHvS6soRGVl9tTB3Tvk4eJeMifFHDdxhaAtop5
         s7jPhU+qD9TNRDWqIQ8YHAFaW0/+SEdsjr28m8m+Bxt1MuzWDhcxrMc/uSTk95nvzS9A
         gQKNxXHrVygt1blpOzt/Grf1HxqtqZ9uIvyxZLdtpUHT7j3H/t8IBItntuoyv7mYa8qx
         XG+++js08KD508Jbqr/H0SkKwVPaYSpsFuIqtXDbu8KynGT82oBIEBs2JJPVWxk3rsMe
         b4NgXloBPoHi+vDYwfg3IHHe8OrDxmlNw/zfOZHSM6I+ArY0rafmWUqp4G//utzK9Bp5
         A+4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797463693; x=1798068493;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x6G9mOzQXCkJWxWnVIE1zVxV9LjQisJv6mH5iFuOadQ=;
        b=Jsq8g0Q4i9cKxHG9+URfhIIxRpbicpK6A+Zwei/oeAk5H9qM5I4nnt1KvzSQaAtrU5
         RdYt6ICsRfcvwZw4WtjbYSn9OrfLxAyfVzcO/EPBEynCqaJAbsb7NjnSf7kz2rat8rhO
         opXQ9uWJP7Iog6i5MwLVoYbJYK0KvFsiWiXTzBFOOx8vzjVVCJgbIc5O1TYvqJRl4I2O
         i1KGsE/GaL//fjQCUbluRILET5Q63GM9JhOqjmBxkI976eui2Ueofu3OKU0vo3U4jBvQ
         bxtStjJuRzBR9BemUaKZ1g3rFSn07pQhOeBr+m4dGKp0Mf8c583juQBmKwT5p9JYkdTq
         t6Mg==
X-Forwarded-Encrypted: i=1; AL+hErEwdFg7o+gu2EtcUu+knZ7iJbjbP4dt6d96TTVsiwFvS3064sIuXGbeSmshDQS5nyxOBXZp1YjwQbY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFKy7welGU7ghOA1bMKYdbBnUVg96qc5ZAePIVbomFGtTTFcC27
	c+mR4h/7CtGElRDF3MJxsnqMEW453Jc3oGd21aIBVA2U2cJzGznRaZVhPKIEN2+0
X-Gm-Gg: AZFdTZfPi0coPPRVo2gRnBTzVLFjcLyZtxijAdJYay6VK7YiSmla7OWzpeIjjlgA/np
	eyEqTExb2tshszrjK1ei89uEa8UAtNO7a2n3JvJcHDp6FWpeeAMhfKOK9zDgDzYt7YO+tGp0Oka
	1azPjyF+VupbP6s5pk2KInAwvIQZn32GKftQ7DALHEdthf6ZeS1JNsR1Nl6oQQlrUEs1VMFFaqB
	OyqUR6RM7xaPU+nfbV9G07tHuJgqllaNRXQsFiAg0T6KeNUOgTwkMQYgEJKV5VpiVClmnff3yxs
	LZ3UOs4njczCaMyFP6RzUUFpar2MOdMr8gaf5UnMTOmNfrNQyONBCHIGA1X163EZTXy0u0MPxRc
	6KK0WjRE3ByncxfhjpQZ3AF/wHKMDafUzFRPpLuPjS72dZKXvCoAG8v9pHV2fJLfAw376ii62AR
	i6MbJeakrfiMc1LREQvhI+QOPGh05gLfXO4JRCSl2g/SZFNgPq0kQDSumMY4aw2tt59HdFMh8tB
	MfmfCgrDrHx7TfTjuoSa2Zy4UoWyF6s9NWaSefWYhOd/hAb0trcuChRrTDTKOyLe1e38jXI/LMT
	mkTQCym7WtG/d7hJpbApWrNTEChGPDpS9T9rmhYin2HBAxavm1Y01AJmncuzt1U=
X-Received: by 2002:a05:600d:8:b0:4bb:efbd:20fb with SMTP id 5b1f17b1804b1-4bd9e0db79cmr78075e9.32.1797463692548;
        Wed, 16 Dec 2026 15:28:12 -0800 (PST)
Received: from foxbook (bfj121.neoplus.adsl.tpnet.pl. [83.28.47.121])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8977c8d4sm231224035e9.4.2026.12.16.15.28.11
        (version=TLS1_2 cipher=AES128-SHA bits=128/128);
        Wed, 16 Dec 2026 15:28:12 -0800 (PST)
Date: Thu, 17 Dec 2026 00:28:21 +0100
From: Michal Pecio <michal.pecio@gmail.com>
To: Charles Yeh <charlesyeh522@gmail.com>
Cc: sashiko-reviews@lists.linux.dev, linux-usb@vger.kernel.org
Subject: Re: [PATCH] USB: serial: pl2303: limit HXN bulk-out transfers at
 1.5 Mbps
Message-ID: <20261217002821.6c89442a.michal.pecio@gmail.com>
In-Reply-To: <CAAZvQQ7iUa7bWGfxcFJ2OuBw3O1xRWOtOq2-NfFgfKHVabF72g@mail.gmail.com>
References: <20261207115609.384-1-charlesyeh522@gmail.com>
	<sashiko-outbox-253985@kernel.org>
	<CAAZvQQ7iUa7bWGfxcFJ2OuBw3O1xRWOtOq2-NfFgfKHVabF72g@mail.gmail.com>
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

Hi,

I'm not the pl2303 maintainer, but I think that some information about
the bug and its impact would be in order if you want a change there.

On Wed, 16 Dec 2026 18:48:32 +0800, Charles Yeh wrote:
> The original issue was reported by a customer using PL2303 HXN devices
> at 1500000 baud with certain USB hubs.

Why 1500000 baud? Are other rates known to work properly?

Any chancee you can disclose what are those "certain" hubs?

> Although the bulk-out endpoint has a wMaxPacketSize of 64 bytes,
> occasional abnormal 65-byte USB data packets were observed during
> transmission, resulting in data corruption.
> 
> Both the customer and Prolific independently captured and confirmed
> these individual 65-byte USB data packets on the USB bus using USB
> protocol analyzers.
> 
> Normal packet sequence:
>     64, 64, 64, 64, ...
> 
> Abnormal packet sequence:
>     64, 64, 65, 64, ...
> 
> After limiting the bulk-out payload to 60 bytes:
>     60, 60, 60, 60, ...
> 
> The abnormal 65-byte packets were no longer observed.

At which place are the abnormal packets observed, what is sending them
and in which direction? Is the OUT endpoint causing the device to send
wrong IN packets, or is the host sending them or perhaps the hub?

> This workaround was implemented in the Prolific Windows driver at
> least two years ago and was tested and validated by both the customer
> and Prolific using HXN devices at 1500000 baud.

Is this a silicon erratum acknowledged by Prolific?
Do they believe it to be unique to HXN and 1.5Mbaud specifically?

Has the proposed patch been tested on affected systems?

> Both parties evaluated the throughput before and after the
> modification using USB protocol analyzers and actual data transfer
> time measurements. The results confirmed that the throughput
> reduction was negligible.

It may be OK if enough URBs are submitted in advance, but the Linux
driver only submits two AFAIK, which is less than 1ms worth of queued
data at this line speed and URB size. Seems potentially sensivite.

Regards,
Michal
