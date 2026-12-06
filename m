Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796525116;
	b=nSICc6uBlnma827FxZdlInciE35ZMEWB4LicGCb+0RyRrsem3Nm4KD/oXKMcdVmDUSOQ
	 fZegMv2gaUsSv9UMD9dyWBQ7jqKOISEU8x2DOw1qVT5RBGlABPJOZP4VPEqpd9mYAEBea
	 fCCaPae7kmyuyopLz17VrleDggNg43wk7UUsOq+3mGUkEMmWysAFev3hTAuFtXTiXNRXg
	 RhN/SXro0RWqVjJX+lfgoMuKL6a2988435Ke032U7Nh37nGdkkIiAZj0DHeRo8hFsM2YC
	 PDIFCnYNXOQKIsMVAfTESgx97fOoVraDGIM53MV0l44ALlM6Xrw7paji1K5htdNeJ/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796525116;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6sfjiqzDryRHr8VOCpRkXfVpE2Ymbrd24rEV6DvbLuQ=;
	b=xpTXd7ch2okMnwfUAry6XX94mMLtJmEwuFSm2AaWBQDunBihf+TbFOPYGBEbTLP7VRoV
	 vH9dOlu4FzRqGzLiWAKGLD8Kv8cSOfFAJFjv/AM2GnFdV23HnL7rN+rqtpwL5O1KSM/fo
	 Zwdk2r/CKM7UDZDh6fvNEb0luymvIXJ6Bk4yQn0HxuSQoow559E3FiT5UGm2qfGqLl1ic
	 W7y6bq4tyrBXS6PZiF+ukyDpJfaCMe/IoQEUofI9CEOg6tL95hBdPNN//YpzWSnOJ6hVw
	 U5kntht7fyBAkY8jbSEpahbLzBd7kabbaIFAtQvpeVWcNpqaFiqpWKjxXDlEIPhs/Ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qGmCnysf;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E4DF60A260A
	for <linux-usb@vger.kernel.org>; Sun,  6 Dec 2026 02:45:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E4DF60A260A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qGmCnysf
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-386d1859e1cso2154941eec.0
        for <linux-usb@vger.kernel.org>; Sat, 05 Dec 2026 18:45:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796525115; x=1797129915; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6sfjiqzDryRHr8VOCpRkXfVpE2Ymbrd24rEV6DvbLuQ=;
        b=qGmCnysf1OblWKH4+LmiraY8YiX4PkJaeMZrTe4HPIWlIvDGTp1DfIkAAoizNQAur1
         +Y/KSIx4U/87cb6DdRDU2qBAU62JvI8eaVMLwo2f4avVOKfmkpxIK29drCGp8Xki9q/u
         v+b0DP3sid/tEIvx1u4NVGrcWni/vq+tTgS1SSUo8xkprW6oVWNuD7wcJSqg7pUjggQu
         Yts6SS/F7SMUt8icYdzjnmJL+ewNMVnL1lzqVOD+N912TjlQY2dpIsLy3/ZJCX3V/t0d
         rP5uCgoFZC4j5ylYKK1zU3Cv42TXueV6p77xHERkS2v0UfE5OhkdYedF3HK7/5+KEqT+
         asSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796525115; x=1797129915;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6sfjiqzDryRHr8VOCpRkXfVpE2Ymbrd24rEV6DvbLuQ=;
        b=CU6BNgXsFEbTkEKbdBo1o6TmwN/1/QTNC0xAmPEwJ1FkJa6Dr4Ee9QsCxNo7n1Cw0y
         tlzJIzBDnwnzDuJsGVaE1TwP9Jwdf9upQhfD3x1EqrVH+pzwjK2pzLoI0NHY0wxrEsMc
         xHXCKrCJwOVCRJiYOygZhe7bNMA23df5GzpfgLk7SBpyOKeCaes9VMne7DhEt+9SH5xc
         iF7AupBu3Uk5dIxBBLybmUOIMM+JvzdU8+rAoDuf17cP4NiOiBWmUwNJBBiR4wlKNw7f
         F1Bjzrzi6lFmc0+u2Q8X16rjkaCFHx8CRPiyp2F0na7Obq2AKATSD1Ewbm2k5P3I/hg0
         TEAg==
X-Gm-Message-State: AB4q+uHtj0erL97xwLYqk8eoOHwsMTlzluH34t1/SIjivRPHuSX3iDXS
	zDXhLSR8V5FDPSBsx8ZbCxgHUCBNGwkveTlXmXUbFn+Hpu8yrWxoOQX2
X-Gm-Gg: AZFdTZcmX9E1agL+7L5G61YPpUvCF/lMBFbY25E9BsN7pvUI/VR5xxP149TDw8QRDGy
	OFv2QQRGM9RIX8ZSrKnEIXJRYWZdlOHOfExmtF3PWjUKsuNnbh6x8R0alkNrezHOMrKIq773NoI
	rQCxqYueOydEJ0AksYFMgxJP2UGIT7W2IVZTvwxY3KVSCpUWodCb/AhMvOEDWzQTSZdHaU43rYD
	ql7Qo4vamAZnbXyFDFKZfbDv8Qe1Ih4UyTN4OZTcn6xzGpWSdyPVCHBp0Q2ZSf3eBZLdq2uai+B
	RMHTYxieyStJW1WTYgQplp5dH5WwZ2SHu3FXWPhWQQ49wvbxESCjLR9ZllB9ugeCTFjjJSCH7Ki
	jPmQBoZKRTjRiCi8+H4/YoDjM3087Ov3hRlyjwstd+BwSD7KePRuQkuR61zq0jd7xl9QzmwpMdb
	fY1be7N3blcCvmpsiaEMp9Ez0UF6tGUaHAWts+VyuB0SjI6BU0osIfb3ZVZzANSPcBt1fuR5N4l
	xZYjAhsVoA75lEFU48L1znKjhRI26fcfzqbMSFsa2LEYpgC2xlBkKJNiRALokJn6Fh0kjIannYj
	kO5HGgvEfQD4g6h+qLPeQVJX+ojlYBaHv06qe2H0OrYLtmQ1xTCfW6aVxBNKHxK5dbb5xjGBXZq
	OAOeormVmexX67UHxXVqDJVQIRLFCXDFspTkivY6qzbMQmqqiJellrz96wETqMi7CBhOQluzOf3
	yZDA==
X-Received: by 2002:a05:693c:42c1:b0:382:75b5:e77 with SMTP id 5a478bee46e88-38742dea429mr9439042eec.25.1796525115076;
        Sat, 05 Dec 2026 18:45:15 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bd23sm25637026eec.8.2026.12.05.18.45.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 18:45:14 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Bastien Nocera <hadess@hadess.net>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 06/12] usb: apple-mfi-fastcharge: Use topology-based device name
Date: Sat,  5 Dec 2026 18:44:50 -0800
Message-ID: <e1baa635052488d31ddc3979c332f1e425b0882c.1796524906.git.rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796524906.git.rosenp@gmail.com>
References: <cover.1796524906.git.rosenp@gmail.com>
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

The device name used devnum which changes across re-enumeration,
making the power supply name unstable for userspace. Use
dev_name() instead, which gives a topology-based identifier
(busnum-devpath) that is stable across re-enumeration.

Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/usb/misc/apple-mfi-fastcharge.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/misc/apple-mfi-fastcharge.c b/drivers/usb/misc/apple-mfi-fastcharge.c
index 24d6a11cb5e0..49644922c5b5 100644
--- a/drivers/usb/misc/apple-mfi-fastcharge.c
+++ b/drivers/usb/misc/apple-mfi-fastcharge.c
@@ -173,8 +173,8 @@ static int mfi_fc_probe(struct usb_device *udev)
 		return -ENOMEM;
 
 	battery_desc = &mfi->battery_desc;
-	battery_desc->name = devm_kasprintf(&udev->dev, GFP_KERNEL, "apple_mfi_fastcharge_%d-%d",
-					    udev->bus->busnum, udev->devnum);
+	battery_desc->name = devm_kasprintf(&udev->dev, GFP_KERNEL, "apple_mfi_fastcharge_%s",
+						dev_name(&udev->dev));
 	if (!battery_desc->name)
 		return -ENOMEM;
 
-- 
2.56.1

