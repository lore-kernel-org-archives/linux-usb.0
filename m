Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912506;
	b=dPOIGV6spZPTivQAksWnv3q6M26k/27K6Gut+/Ri4TpIXByCLkIFXb1cmye7JZfsEQu7
	 cJXzoVJOmHQFxcRHZTNZF1oTtKFhOFCC3mbCPY0RIc2XKGyTsRk6dg9GPB4RczEUJPciN
	 qD2eZmZUSk2C5TXHO6akyifDyONwEu+4l/qGVuILcfApz5IiIElie3z2rTmY4b/wxq4f9
	 nMmls9EQ0TbEiXBdU85K/yj0sbhb9b2em8uwEjpvLsBPv1RmTFaiQNxJwUl6fkfMbSStx
	 dghYDKWNL4vAZ/jK5boNCT+G9926vVkEeD8raBBiT9fz+5kavBIIsIe4+SlQa830Bww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912506;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=TnuJ/9nDNHnEyyDZoO4uBSVs3Sb64egQ7wZzQFQyuvk=;
	b=c4tSRsfz9IDRD4m3VfZH2JZXSWZQNjh2B5And5Z865spmIKjBLrbTD4dxnc0HZCyNWwh
	 wEvcyqYZNZPdpvIwvgD4mVdt088beU/ON4Ui81EqVqGQE/XoUHW0DLsNhfpiiAtpHOh7H
	 96W6Jwf1TqWTAESt4Xf5vlPNGPOzXTiRfRD5nLbFyjc4KvKssXXqJkf5H9jn5Pq09Ia8m
	 HZpbOkGbAl5YHIOIS0feqN3V7UpQBcPKjGM6TkxJCRuWQMOifP1TcanYBsXUwGJS0P7/W
	 cWy19zg/sODcXuo4JB4p0PsK6tNzTeY7zUZZZROpJRyRR8vc24dxEMuAsGHoVC+t5QQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b2Dt5ghx;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7CCA606A6A1
	for <linux-usb@vger.kernel.org>; Thu, 10 Dec 2026 14:21:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7CCA606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b2Dt5ghx
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb70074ab2so18280315e9.0
        for <linux-usb@vger.kernel.org>; Thu, 10 Dec 2026 06:21:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796912504; x=1797517304; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TnuJ/9nDNHnEyyDZoO4uBSVs3Sb64egQ7wZzQFQyuvk=;
        b=b2Dt5ghxAbxhoPSQ4Lk7ZJldA7ZwFPE5tWX4HktIMT0QVF6lwEULIHQPIErnI1Y42g
         foSWNUIXUeF3VRZn8akQ0HpALHdY2I6Bj/RztjS95ZgJLVsMyaExEDb0Q5LQ7Zq2Gh0O
         wDFzyAVq3FAqV4AN3EiTIg6hIhtXG7kA6stA9Rjgbc6zZLbb6vHDx0MQPriW90Cbk9Gy
         ZBCPZJiW+hn2yiRyAnQAHaKRyw8zfbVZT2Om4ajf6Vg0XNyCqGMsY3PUarRJkmwjK2qO
         CVyvr7diwyaSSSqVn+c8gCwhiCmrVkx/pC1mAgRHHz1GEtUfG7m0Bt3eX0ctNz1ENOZo
         A+3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796912504; x=1797517304;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TnuJ/9nDNHnEyyDZoO4uBSVs3Sb64egQ7wZzQFQyuvk=;
        b=gke4NLNNzpEwnSgdBOYM5WhlQckFDyo/+5CN3lkWO9grc6pVUwcinDfidEaciHAzjS
         t2XURPDJYECo0E5R0Ky70UWFYrW975upBPZIQPoUhIuKWcWgTYWoyK5DjFBiYQXtALhp
         nE3CqPJ94cyJCIKS2UcZePJIezETH2NCRIrw118Ke36uDJRSID8iiCnRUsuWH0teFwGS
         yl2LFdxd3NV96SFFXWPXgHWlv2nswB1uPTK5CwcUe5U/BfNmUt12AnXP/Btd9hxx1Wf5
         shyojfJC5VNNT3ZgOgzhRaRS66qnNptxY8F1OdzATDU9k9UIEEheuKcVe4KMFqr78Rl8
         4+4A==
X-Forwarded-Encrypted: i=1; AL+hErFF+EfwVjbmYREVNG8u5/2rMv/w8mi3TPk+780Ask1NiUmrh6fFnRxjU7CKQ3TMHtKxu4SLzzX4uww=@vger.kernel.org
X-Gm-Message-State: APuU4Z/9U9mqvuFYW1vysR0sUAeJhbJ7TM+je97OvEvTSbhZmgoPPP3l
	h2Aw3btxs/3BJ32TkNYpDnes0KmiTT4Jnb8l+y5P8qzBY6ELd8UQR1I7
X-Gm-Gg: AZFdTZdO7SX2IpHKkPVqv+t++7iknPxHQo7QivBgEN4W/zsduO0lpLVICSvLS5/6ZBs
	NfOnIR16c0rM2CeP3NiyxwL44XX96+0uu39RBWLdbcx+N0bw2XRSVuNQYYzG/iGUvrqg8Nmm4PB
	6Gef4CGiHWmpeZQuhUcwOeYV/Ekjc+ZMPgNzNHrfYW832UM16HgT0stQIvui07u6FJgtqzy0qfA
	Fky/Pp5NAzVaHxHqvhHIl/xQUuhlQ6K/ZtW9T386XQ27zBJyIyWdstdgudztfDToa/uNjdsb60Y
	MgbZPoggyUE/jtaKoQOWg8SuOsIdM7YbxcrudhaWpNafbP8Shqey6hW8W56WcEw3D/nrZKjJTKX
	lkAbIyAqiJ5Rkhw6uunnoSKbdDhUbV+CObyH2kQRVxBIypKhpy7GYOtZ/Gpz2knFI5RgWZpgsx8
	9jE1ep6L3tvuNV6UMLHwIG8dgFqCb+p0dcKWB+qc2a2fHPW3LRExJ/Ar1mjmya42ImNN/C5I9oU
	GYXjFA9g+7hpsa05gp742c9uGsxoQGcV/lfNzUPEoLK6ngPnpuNb/5dBkGONoS3nnfs7cv7FvvG
	FilctIzunuf9uB/37t98fDyKVny71qN4/7s9CndqxfhQLgqahuw3CZCK0wuyhtCGBon59q3aEFi
	1
X-Received: by 2002:a05:600c:3b04:b0:4bb:d24b:91da with SMTP id 5b1f17b1804b1-4bc0ed66394mr106336275e9.33.1796912504076;
        Thu, 10 Dec 2026 06:21:44 -0800 (PST)
Received: from [192.168.10.105] ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4a9c31sm59389535e9.5.2026.12.10.06.21.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:21:43 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Date: Thu, 10 Dec 2026 14:20:48 +0000
Subject: [PATCH v5 08/10] soc: qcom: socinfo: Add SXR2250P SoC ID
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
Message-Id: <20261210-halliday-dts-v5-8-43cdd5b695dd@gmail.com>
References: <20261210-halliday-dts-v5-0-43cdd5b695dd@gmail.com>
In-Reply-To: <20261210-halliday-dts-v5-0-43cdd5b695dd@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
 Radu Rendec <radu@rendec.net>, Will Deacon <will@kernel.org>, 
 Robin Murphy <robin.murphy@arm.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Wesley Cheng <wesley.cheng@oss.qualcomm.com>, Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Herbert Xu <herbert@gondor.apana.org.au>, 
 "David S. Miller" <davem@davemloft.net>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 iommu@lists.linux.dev, linux-usb@vger.kernel.org, 
 linux-phy@lists.infradead.org, linux-crypto@vger.kernel.org, 
 Stanislav Aleksandrov <lightofmysoul@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796912470; l=1280;
 i=lightofmysoul@gmail.com; s=20261108; h=from:subject:message-id;
 bh=0TEV+PmG2AXZY3/qzSypHYsOGcmB29liY3lBLwzGes8=;
 b=+pOSr7kkyFb9Was3xR4nGe5C4zX0iV5TuHY39gNpA6joJWl4GSxIEP1LXIYpiIx1xWjrdG6Wy
 acrUvC2+XdyBbmDeKGi3z2xQa5e0LeW5ynJD0C2AgDfSFLHy3IaW8Ph
X-Developer-Key: i=lightofmysoul@gmail.com; a=ed25519;
 pk=jeRUlfmkhE53CJPoeIIXgu7rTE0ybDRH0HQrEwbydzg=

Add the SoC ID for the Qualcomm SXR2250P (Snapdragon XR2+ Gen 2).

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
---
 drivers/soc/qcom/socinfo.c       | 1 +
 include/linux/soc/qcom/socinfo.h | 1 +
 2 files changed, 2 insertions(+)

diff --git a/drivers/soc/qcom/socinfo.c b/drivers/soc/qcom/socinfo.c
index 1b18f3d7c061..d63d7864b7b1 100644
--- a/drivers/soc/qcom/socinfo.c
+++ b/drivers/soc/qcom/socinfo.c
@@ -553,6 +553,7 @@ static const struct soc_id soc_id[] = {
 	{ qcom_board_id(SM7635) },
 	{ qcom_board_id(SM6650) },
 	{ qcom_board_id(SM6650P) },
+	{ qcom_board_id(SXR2250P) },
 	{ qcom_board_id(IPQ5321) },
 	{ qcom_board_id(IPQ5424) },
 	{ qcom_board_id(QCM6690) },
diff --git a/include/linux/soc/qcom/socinfo.h b/include/linux/soc/qcom/socinfo.h
index 1241a26008b6..d33b26d50754 100644
--- a/include/linux/soc/qcom/socinfo.h
+++ b/include/linux/soc/qcom/socinfo.h
@@ -170,6 +170,7 @@ enum qcom_socinfo_feature_code {
 #define QCOM_ID_SM7635			636
 #define QCOM_ID_SM6650			640
 #define QCOM_ID_SM6650P			641
+#define QCOM_ID_SXR2250P		649
 #define QCOM_ID_IPQ5321			650
 #define QCOM_ID_IPQ5424			651
 #define QCOM_ID_QCM6690			657

-- 
2.56.1

