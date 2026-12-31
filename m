Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798737997;
	b=SiRxd4fO/UsPnaJfuSMYtUyFYxB14gHtsD3uLDCi6CT0zQPhiGkxANjfqNi6ylSRcReP
	 aRMB0bqYTBTP9iXSQPKjMAFXE/24/tZSPdCyMkaSfFegrcNhlBZMlSGzjmvEVAC7KEW+s
	 kE4gN0iYi2kt0oYQ3hQxbhIuRgz6+gPa7nkwSe1KrOOCHf9Vnq6Vo8OgJvUxDAhAsy3GC
	 U4jRZ63OOmHd+qPG4J3u/U39TjEa8bmeDrHcQy9AL55b1vcQDhV0h3vbcgu4Kb9l1bU18
	 APSas4Hx1XKyJpj/sbYK8f8WLANU6qvZHDVVrIwnWmSVUVRZoSN6i+Rl7d2ey3yTHgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798737997;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=fjPprOKdTVbLAxT7AGuPu4OKsTKJw5Ra4KLnqx5QKPc=;
	b=fjvAwPzYkjGDr77/WhZwUmii8MsMqlwxhYhOXDHsTGzIOYsayclwJ0eF3vasS+Tq19Sf
	 TXr7YTUgnWIRz/qHGKdH6OzLrPCHif8f1RHyItQwLMGp4GXLBdJ0hQlJJHuuHtzC8c31G
	 AiGkVmyp6PSxOvklHneh9EbT6e6brCuGUhvcOKOe9L53WAfLunq35JI7IyYzRszBMai6H
	 p5ZRCKMx1MvgwI5rj9MQS+x3SEUKOWYX/hPll8axRIQPoUjaKC5aTau9cD6dYMw2zTHA2
	 jrU1dhq2NKcWbS6xqzWwnXqOn4ZvYbqHvOClLYDZFt5uii5CMS+Nscvy/gbxZtCImSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z0YPnIZu;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F399606A31F
	for <linux-usb@vger.kernel.org>; Thu, 31 Dec 2026 17:26:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F399606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z0YPnIZu
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4ef47a892afso925150f8f.1
        for <linux-usb@vger.kernel.org>; Thu, 31 Dec 2026 09:26:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798737996; x=1799342796; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fjPprOKdTVbLAxT7AGuPu4OKsTKJw5Ra4KLnqx5QKPc=;
        b=Z0YPnIZuqzSLgWZXRJz8pnC2qV4OeMnTYTUuVb9M3nbtyvqe6tw4xkQZrBYNNX4HH2
         fdz+0fe//bzJSPLiTSZvmpJ/MZ3mwPhT1JCOmavaH7jf3bBEiRBpTcjLgg6Gs73FVfJo
         4KjxZ+Ttb5WCnSXvN5cuWYYSwIi3nvS64SjiBwNgQLAG4WNLaWWbSJON9C7Jt7BZIJaj
         ZDkAeTGPg8QRL0l0Ns96bHe6d1fFTrRxS10DbI1y+EDSyB0boTIBih6NJHxgUjJNMn4t
         qFwh3Ee/UE1leBAtbHABU9qX3JSE5cch+Ah1NXtB1AwRlwpyrCGHbRluqviS7xRbkEMT
         ELqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798737996; x=1799342796;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fjPprOKdTVbLAxT7AGuPu4OKsTKJw5Ra4KLnqx5QKPc=;
        b=TeNFByjM72Gtw4A0Jyk54bpGhsfmk25TNmaNA41UKrQ+JaklZ3V550J19lZ+7ecs9e
         sw7sbqFHjfHLRPRGhZuAz9kLmHbQgt+AKLx64Y8ukORV0JhgVLqRJNiB2jDSep6dVjeQ
         EkqdLYUU8dX0ZObgU+F4nsFmRl+hCA2GVf1UTmzF7IXP7xlJ3KTEi5jeDKFYVcp50mtD
         ccYvgJmiec7IXO64jBoYAmc9CEbsSSKhwdAW8Zv8h85iXULD4tV2qgIfVhoMLFw6n2/v
         lDN18OEJxfWYuT697ugNNxvwSrMtLRTkitY5XQp6ujca7vh601mLA0Ta36LEaICid45o
         25hA==
X-Gm-Message-State: AB4q+uGTEaHJEmW0MZpUh1ukYPKvSckZ+sDHDF7gTe6bikDhlhqagrNB
	UTHSYlrOZyWGegXhIJ1B8XlCxePwuAnjMFhdppfGE3ZUykLfKYWB0m5wxZt+KN79C4yKwg==
X-Gm-Gg: AZFdTZdVj5DFE140nIwJ5QZnch1EpgXeGP11DCCd29CvD1jVhe9d3zwoBmQafwbMUQL
	nl+IjjsZ8gPfrupNtkidC0Un4tDRbcCYzfcFtCINrSv2AofXtnSm64xDZ0D/vdBurGAcrliCgOs
	QMbr4DxpOylRWT8lGh4hjS7sqIGimIPqJwXRn/hTSgNGO6KGw2BSdBChjLTC0wzqqwenwiWo2Fc
	/8+GWhlyjlPKy/DyZQXIMEQKaGu/jv2TQtrNoaZiTcMIsxctk4sWbSakcjhhLrT76UDULFIiDgR
	ZF5SpShyOyqMyK7h++Uqg/L5xAswBaAu0iCaUXn/2kEgruc365Bd19+QGGoTeP4pQI0iiBxshV2
	f5B5lUkvH2qwTZbKWnA1Lt4Px2pA8rQxPfxG3zgaRnXp2peP6cJeLj2LbxfB+D5U2KYp5fyGR/O
	iA/uA4Vif3K4TwqwIPOW1zzskTeF3HPFp9zxbALexCmTpRDzEWkf8lHr+TUZKyNfIFcBVWKBq8Q
	1iENycGW5Mz5PXoJRcOmhHfl7glArPEn6m2HgH9y3JAsA8kkiZZ2ggatlDABksqSjAZMqVfqvNg
	6NZ55XT9cd/WwIkjRuiZtplHcjUyrXKPyHLU4G8X+nV4fSmH2eXRTBwG/Pqm1dqddvhVWIT7i5q
	OV4m+aNRdAYgwj2yC2A9Itk+6IUhchiOFzTxEe2ChNY6p4OvtYCg=
X-Received: by 2002:a05:600c:e558:10b0:4bd:d38b:41f3 with SMTP id 5b1f17b1804b1-4bdd38b4648mr287099545e9.0.1798737995602;
        Thu, 31 Dec 2026 09:26:35 -0800 (PST)
Received: from aether.tail04ad90.ts.net ([5.176.99.166])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f95dcsm978389075e9.7.2026.12.31.09.26.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 09:26:35 -0800 (PST)
From: =?UTF-8?q?Yi=C4=9Fit=20Turan?= <yigitturan29@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-usb@vger.kernel.org
Subject: Re: [PATCH v2] usb: gadget: f_fs: fix use-after-free of the gadget in ffs_closed()
Date: Thu, 31 Dec 2026 20:25:54 +0300
Message-ID: <20261231172628.1718157-1-yigitturan29@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <sashiko-outbox-294105@kernel.org>
References: <sashiko-outbox-294105@kernel.org>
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

> When a concurrent rmdir removes the function, configfs_rmdir() ->
> unlink_group() -> unlink_obj() in fs/configfs/dir.c clears
> item->ci_parent with a plain assignment ("item->ci_parent = NULL")
> under subsys->su_mutex. Without a matching WRITE_ONCE() in
> unlink_obj(), this triggers a KCSAN data race and does not prevent
> store tearing on the write side.

This was left untouched intentionally to keep this Cc: stable fix
scoped to drivers/usb/gadget/function/ without pulling fs/configfs/
changes into the same patch.

If maintainers prefer to address the unmarked store for
CONFIG_KCSAN_STRICT=y as well, I am happy to send a v3 as a 2-patch
series adding WRITE_ONCE() in fs/configfs/dir.c first.

Thanks,
Yiğit
