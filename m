Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797348055;
	b=N5qcislWhRUQdusdnTyoW7NNKNf/40wtEeJod83/0QRuTpiOgv+ppgFHIGqvCdXG55MO
	 OYfGb1DiaO53zhzMMlxFbHNjJTzJ/+f4bF3K2lf4GvyEw6bfb3nITFz8WND9r8GL0KW59
	 8b36R915C6xnHYOZVFu5YsWMlZFFsvfMkkRHRoBpc9L8MkEYCj30cNqsVLK0OLbcNviBg
	 Q2ikzGcikJhNEdjvJ6p9FyqZebQapd5cZvg0gF7BuE7X3HTG8n5AFjaRoclO6l+uPSSNm
	 nXIiyZaa0D7Dls3zVcQ6LqnFbNqU0q7dmrykP5N8gvp6bThG8smr0K28pVDcqpQoW8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797348055;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=OfTbhsP2vhgUmsjuXQ9P10UyHXEIoh1AOkphhU46J24=;
	b=ik/bzCkanoNANapZ03sfcvsFwzkc49kZuww4T+7EjSptW23fd1rtiER5PreNxjQQGkg0
	 YrRzTPHNjifVi/EYD/qzCWKLFOwDEBqJHIzC9cmnIVvn0skHw7pjEAbsbxuBrulHKFmvh
	 nPszZT/IH5UkP1UruRMy+j9HlTb6C0WiK6F10Ecm/pHf197Cnh+pStOH4nbo9Zl9RProB
	 8SjShKI+kr3SG/XJ5YKFG4TJwrl4TlO5eiVXWUaMKa9EwReuHnsSQ0buYkC9vO2izBpNx
	 ShaKfF4pZz+Wjng2ajnbF+IbKrNBCFFOFb6/pinXfUsR+ufEtkG9N6w0osDfXERhFWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b="T0C/e33D";
	arc=none smtp.remote-ip=209.85.208.172
Received: from mail-lj1-f172.google.com (mail-lj1-f172.google.com [209.85.208.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68047606A31D
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 15:20:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68047606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=T0C/e33D
Received: by mail-lj1-f172.google.com with SMTP id 38308e7fff4ca-3b0967fbe4eso9606711fa.1
        for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 07:20:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797348053; x=1797952853; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=OfTbhsP2vhgUmsjuXQ9P10UyHXEIoh1AOkphhU46J24=;
        b=T0C/e33DSWt4GTaob5FReA8DwUORwNg+/J0dyYkPZH7V29b8eTaJ0j6b93aQM+RwXI
         X/zCMuBy9+NZl5sN/9Lqt2tE0nxLh2e5Fq5V6EZ1XcTGtuagvakVIcCiaAY1whdvo/EY
         gM7NE4FyOkJCcUEEVp8jR/VILDguzBhHBT/W0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797348053; x=1797952853;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=OfTbhsP2vhgUmsjuXQ9P10UyHXEIoh1AOkphhU46J24=;
        b=JAl9xeD2D8z1WCbpwRLJS+kYawVh7K62VaEAJyIMEIaTwYiY6gJc4LUrQl9kFMAPzh
         PYcWLK7njpslNYMKT4//3HI/rYGawZhNoSB9W9HH1wX4go6WqXdSNnbJGpsTKF2ZdDBz
         GLh57ThcYXYX84KdVjaeAdSCovcS5NnzQYkbwMuWPNntXQT/2umrhXNP3AttSNGyH1Gj
         jDPIThqOAsLYGW4Yv+RuG/FM6+IuKRad7xbR+tdwV0o94cmGM+xs3MfuMW+533Qx59nE
         /uE2Tx/IFvPrvd8f7tNSkAL5htq0v9zrZzD7HsK2lMjXOq/0/mVcCBJZD+cMatR/xpuq
         PlKQ==
X-Gm-Message-State: AB4q+uEnLBzuB6HMkag8/gXMGHhDaWyjQd1X2yjVqjdtDdXtDclyhlcU
	6yLETotUOIoXS038XsRidQuz+4IdjIgVIuq4Y+KChhti/+dePbvZMFUCedaB6zfd3Q==
X-Gm-Gg: AZFdTZf45m2/YLB32xwWNgZNx14X5jI5lTXWMco3I6S+crLp7G5Coeq3AhtDM7YC03k
	BM6QwRxZMCg2EcQrM6EVL94UIdo9PR4bCbBVbm6QS3EAwX5fT+6ndWWBQ0FEPYe+1Rtz0T2hpII
	PGH4L8Zb6juACLGwji2VSkgYRvF/lQtZpXSkQ2bf6Bd4PFNGOgi/TJKdO9sTKY2AR2JEp0DuKr4
	uEVh69Q+ae6duE9FyS4PaWx6++DOgQIckq4emXxMqStIFjka/ujWd4W+a2WC8eqd21UXCOIp4ix
	qvQYIMHWMpmXd9qrW3jI2UL3EG+/dPtHYli4luHAPtk6HrPhsNJSsGmAvgGL3zS8jhq33I4MmCJ
	Ldeq2KeqibzvN3YmlWvOPhnmGJ4ZKZecXwj6BEvxqmHxQuUgOzNQzakVFigiu1mY9Lf/ztXODQy
	oRkRdUGWDkPTq6B70YjCmYq6UYQylRq1DulwDKJy1zZurdW0nTZwH73Kvj7YjTfBSblHRZ3sDlV
	YAA/l9DqLc8pR/MnPPiLJXnLtvlm+M0MabIO9d1ojxIXkkorZZEdjLl9UJfS10dYpcdoEyTx/Re
	j45IZHTQ2IvlLDkIGKqHxMVvFMbBdMyCnw9/+dxvigqNhl8S7Sk9ScWya1Hl9HctWiU7Ljllw8E
	MVNUzVRSJzg==
X-Received: by 2002:a2e:a5c4:0:b0:3b0:3ae3:50c3 with SMTP id 38308e7fff4ca-3b87504f369mr10226791fa.18.1797348053551;
        Tue, 15 Dec 2026 07:20:53 -0800 (PST)
Received: from ribalda.c.googlers.com (214.118.88.34.bc.googleusercontent.com. [34.88.118.214])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b8db105bf3sm5263641fa.37.2026.12.15.07.20.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:20:52 -0800 (PST)
From: Ricardo Ribalda <ribalda@chromium.org>
Subject: [PATCH 0/2] usb: don't build of_usb_get_phy_mode() into every DT
 kernel
Date: Tue, 15 Dec 2026 15:20:48 +0000
Message-Id: <20261215-usb-common-v1-0-b8cf586ae8a2@chromium.org>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIANBaIWsC/yXMQQ5AMBBA0avIrDXRohFXEQutwUi00kEk4u6K5
 Vv8fwFjIGSokwsCHsTkXYRME7BT50YU1EeDypSWSpZiZyOsXxbvhOlLnVdFlledhhisAQc6v1n
 T/ubdzGi39wD3/QAUmW3+bgAAAA==
X-Change-ID: 20261215-usb-common-bd56384038a6
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org, Hidenori Kobayashi <hidenorik@chromium.org>, 
 linux-kernel@vger.kernel.org, Ricardo Ribalda <ribalda@chromium.org>
X-Mailer: b4 0.15.2

Make of_usb_get_phy_mode() build with CONFIG_USB_COMMON instead of
CONFIG_USB_SUPPORT like the rest of the usb of helpers.

Now that we have an of.c file in common, move the rest of the of
helpers there. This does not give us much besides nicer code... so feel
free to skip completely.

Testing
-------

I have tested the following configs (on x86 with gcc):

1. USB disabled, DT enabled (allnoconfig base)
2. All modular, DT enabled (defconfig + COMPILE_TEST=y base)
3. All built-in, DT enabled (defconfig + COMPILE_TEST=y base)
4. Built-in, DT disabled (defconfig + COMPILE_TEST=y base)
5. PHY-only modular, USB=n & USB_GADGET=n, DT enabled (defconfig +
   COMPILE_TEST=y base)

Signed-off-by: Ricardo Ribalda <ribalda@chromium.org>
---
Ricardo Ribalda (2):
      usb: common: move of_usb_get_phy_mode() into usb-common
      usb: common: move remaining OF helpers from common.c into of.c

 drivers/Makefile            |   1 -
 drivers/usb/common/Makefile |   1 +
 drivers/usb/common/common.c | 160 +-----------------------------------
 drivers/usb/common/common.h |   4 +
 drivers/usb/common/of.c     | 196 ++++++++++++++++++++++++++++++++++++++++++++
 drivers/usb/phy/Makefile    |   1 -
 drivers/usb/phy/of.c        |  43 ----------
 include/linux/usb/of.h      |  15 ++--
 8 files changed, 209 insertions(+), 212 deletions(-)
---
base-commit: 741be8d29b7ed4f9410ff8e70589e93b816f150a
change-id: 20261215-usb-common-bd56384038a6

Best regards,
--  
Ricardo Ribalda <ribalda@chromium.org>

