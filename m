Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912491;
	b=wCSmGDQjBxuK4gO2NIZQKkrqNJAJslIdrQyH0Lpyd+6JVXxmDDqxDSEnFfvQ9P2/CZRA
	 JZxzIDHfWuFrYZ1/u0j+uH+VS9L0/lwvBgmuzlFUY4CAimr33XRf4F32UmNKMwmUENFu2
	 yvZJYYwbnmWb9tCNs+YEk26584J+FAB0LhnU+LlS11igxHcvpv3mXB57hHKBu34NMnVzI
	 lwccHwqevcQNquI49PbScS3tHQys9tuUzSHp0x+Nbbc1AsSkV/Qzq2oK/RR0tyeaTR5Kt
	 XjpKNOPl9TsPy4FgrOlwbbQX/3q7ugpwuxd3NKJZXrpeakhLjEDN7imNuiMtwxngnWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912491;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=tZmjGJEXctPQioUz5HNHMEpqPgMmW+AxTwrXG0KCNPw=;
	b=GOnZ1qmZqQ1CFIQSDT3e5+Dja/FyOc7I067rQi2/sM4CJrMqWvYBLEsW4xJb+83MXlc/
	 ifmv9lyCHIpbEifbPnUc77Zq7QflxrGQ3V6TbwMpqJAsPh37LhzJnRGunmY9VJKS3Dynd
	 87mUriFHItBBBzFVNkE4/T1ztgKH+EnZe4RmGqVASxjsyy8cS/rKO8i3LMG3GQSnHtWll
	 lmfGc2WOat39TEBGRjZOsvTqdY2f8v8qpv/qhTuzreJQJIqdH9W+xSWyCGYWTDSe6Rvqg
	 eNeVnbKG4Qv5jnasjOezC0d6IXjyDyB/hX2iMgC6PQLs5P+3JFPl0e7K4KnHHbwOiRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ujUDTfA6;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F6E9606A6A6
	for <linux-usb@vger.kernel.org>; Thu, 10 Dec 2026 14:21:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F6E9606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ujUDTfA6
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4a5b2be99a8so16468715e9.2
        for <linux-usb@vger.kernel.org>; Thu, 10 Dec 2026 06:21:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796912490; x=1797517290; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tZmjGJEXctPQioUz5HNHMEpqPgMmW+AxTwrXG0KCNPw=;
        b=ujUDTfA69pdC0wCqswyi4PrsZ3dXV6jb3r40eiyDbeYQcAiRyeYaj95Vt4fv9sBdb+
         mZ5OT/LL2ZWcQ+5r8oUzys3AJu4R0erKyjRbdk7BLh9xFn0qzI5AsOSdLLGLJ1i4FL0h
         aiCVFUJOb8oAkRPhIs0Zve+/NcwBRqZfdjHM0y2DpsRdcODzLdG+VyKndUFCfZwOCBms
         tNO8sNRV/C5sZAKV6Rsc5u3JMTVLvryMpjRty4jCSPiEQrmViqK0Os3JY/QUd440vgrE
         bfC0A8AnJvSrP6H5UKOYTcWS5uL9lW2yR6em42eBgEgqsO4jaw5nxx0VDqmz1MVzila5
         Df7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796912490; x=1797517290;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tZmjGJEXctPQioUz5HNHMEpqPgMmW+AxTwrXG0KCNPw=;
        b=bMxFkUPO0FAMdQ4zwThV4cvIcLgyI5AuUjczkpg3fZ3MYAYsqr1FFIWUryAT5Odssa
         VwPCGbuPHZSQO9tuuRAna/kEHOUFRJlM5s2LNiCEm1mZfhJdUcQVIJ5zYAtdni46IKtW
         twYl0MIZxVyhTos3oKHuLXErOtTUUTQPdrhzJGyxj/SXQlWcYjJzyegFQ2+t8VeN7AJh
         E7mjM94iOI3ECqgr53xoHpUmLo2bs5EoHnqn68lYyBfgW6hZ+wrdERg8L6Ljg74fv8hI
         Ia60ZQXdLAy7untBhET/VL9/dHhnSPFEG9myxQTp8y/7cbFeQb+UX4CyaAvOiPJ6z+Vv
         /wRQ==
X-Forwarded-Encrypted: i=1; AL+hErGSn8nHI84kLK96UXHUC7uTjW4/6oxW5IEIxNJYK3wsMZpzMgNyV3cHeJgk4Ag/UXZxyug3XbCu0z0=@vger.kernel.org
X-Gm-Message-State: APuU4Z8kzi6amDXDPe6Kd+f8Op8uQT8fnxhkpe4NgAwXQxx3AOe6KpWY
	iWhI2JYT5/QyvCSazuvJ6Qgw25S4bxMBG/TxYvfA59MaFqszvwpj/6RB
X-Gm-Gg: AZFdTZcWYctiXI90WFACgmFHKnx7Nen9UQitPzsvf0duFDuxV3Uz1miJIqks1R8+OGI
	OH3qISnUTbnwnf8zTwUV68MVs94PJsAWt4rzHsBMKTnRwCAUsgZpmC3YrpAwK+KfFRtEFYoKDz0
	7kUH2UUxg7D3GD2Egno6/EXSFaPKUjDquUKwDfxLMO8dWzEksEM4a4zR9Nkkk5wwkeh8VdTqgW8
	vzjjqDrb+EsCkbWMPhdmXdLaFqE2FXbMDBGI9/Ngo85qdQVmKWsDkgl2tgReAXaVX/2AAEK9Ya5
	sxvKAl7x5C5jFk0mbfiWdaVHR/u/54KTXXuA00VOFBE/oFU/U4VeE1Xozq9T+MXHouzUOQrY6Oz
	JA/LW8FuvextUwGkATxdRPt3L+hNmXmN4jLKetgbAIquGr4QCkkYv3NurcMAVjmnqU8IAw8e4sb
	risfkBAthBxtmKz7phFRmp3Tp5YoVfL5NvjwHYqfjvuDpX63300Tz11jGxSHlOHaxCnogHChbyE
	5MfagEppdWQxVfYz7nRO6NNnYS/qlYIWXDzX+MxUTveorPDIsqi4ChviwPFbvGPspLNsU9nHPUX
	n5o0bxJE0vlYmq9s8cSr85Pm9srtGJDDexT9+0ypquBCwbWvsm77WCU//SVjJNIcCaVTpqAs4dJ
	i
X-Received: by 2002:a05:600c:64c7:b0:4bc:2368:13b8 with SMTP id 5b1f17b1804b1-4bc236841c1mr18000115e9.29.1796912489804;
        Thu, 10 Dec 2026 06:21:29 -0800 (PST)
Received: from [192.168.10.105] ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4a9c31sm59389535e9.5.2026.12.10.06.21.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:21:29 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Date: Thu, 10 Dec 2026 14:20:44 +0000
Subject: [PATCH v5 04/10] dt-bindings: phy: qcom,usb-snps-femto-v2: Add
 Halliday HS PHY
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
Message-Id: <20261210-halliday-dts-v5-4-43cdd5b695dd@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796912470; l=961;
 i=lightofmysoul@gmail.com; s=20261108; h=from:subject:message-id;
 bh=nq2I76WtSoyzNXWSnUp5g1XlpOyHpW4jDegy1F7Qxn8=;
 b=eHYWjTX+KUiaqBeoRH7P+Z+dHoc4SlCalMmJsRHT0wgN+4gLJkUgduvs3fAxRWQkDbPA5bk2T
 SJXMlmXhE/6DbBI1YAb/ZrlSenYwhugRyxPvtCclFlxdn1W8adADULo
X-Developer-Key: i=lightofmysoul@gmail.com; a=ed25519;
 pk=jeRUlfmkhE53CJPoeIIXgu7rTE0ybDRH0HQrEwbydzg=

Document the Synopsys femto USB high-speed PHY on the Qualcomm Halliday
SoC.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
---
 Documentation/devicetree/bindings/phy/qcom,usb-snps-femto-v2.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/phy/qcom,usb-snps-femto-v2.yaml b/Documentation/devicetree/bindings/phy/qcom,usb-snps-femto-v2.yaml
index db00f5a99d80..0832f7c6ccac 100644
--- a/Documentation/devicetree/bindings/phy/qcom,usb-snps-femto-v2.yaml
+++ b/Documentation/devicetree/bindings/phy/qcom,usb-snps-femto-v2.yaml
@@ -24,6 +24,7 @@ properties:
           - const: qcom,usb-snps-hs-5nm-phy
       - items:
           - enum:
+              - qcom,halliday-usb-hs-phy
               - qcom,qcs8300-usb-hs-phy
               - qcom,qdu1000-usb-hs-phy
               - qcom,sc7280-usb-hs-phy

-- 
2.56.1

