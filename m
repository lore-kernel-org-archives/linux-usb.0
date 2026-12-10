Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912484;
	b=XvhhrnqJHn4xyAUuQZy0VvzWN8abJjjOFF5lZ53pSIFy68wY6id/nGG+bkBmWxXvGyoW
	 9vojMGJM82dzFXDWuqSBMeLvwafjeHShVbbrXLp7S0hZsP+jC1U+RyQ/Z+l8PhpH6qZKv
	 WIrl8LiePsxI/iQCe8WJenRqr3YyksGYMUM0nN37h0ubhajwZsaYnLY8lGvYph1VJyCds
	 J1qSouOnZQRJbRdgutRBNlbpy1OdWvVvw+sGGMkadH+ACRVB7gW0OBB/J5oUOfppPICwb
	 x5L2RCQ2pB0LWl6DCv89mj3QBJDTINyc4+waSNegbJUXSZ629jkJsvX7l7l7n8wghFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912484;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=TFUzpQjxOH0e/YOdQtp1RGfQoeAW0PS1Qi1p+CelUFQ=;
	b=AAcD4CiLafUyvJ9HTBgPK3JsGpaQri2oMkTgCGgaU3C+XkDYCZs9qTbQv/k2G3jjbazM
	 ULGkMxEtLkS7+a43xv9U/K7yQrpmhXeGttk5J42AaZRE4kT/kTbKsMXmN/VGu+2B8D9Aq
	 FQt1sh+Qar7//igV02oOM2Hs53uO5kqayyi5Qt19lTVt0eSjPM/Z9W81pUU42wPOuAkom
	 yeQiL4+HH6LaaGTZdm5kHaPeV3nYjT8Xu+CveJqeg1SjdOzKx3xzEw3+BPAXoPhQQHoRE
	 LTpfKqLkbBZziOkgsWF6g1mUlxoeynCNK1rJ2Yld9YvfJo0wqJRcyDLun3ox0M+BtoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VMLLpjdN;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01EF4606A31D
	for <linux-usb@vger.kernel.org>; Thu, 10 Dec 2026 14:21:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01EF4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VMLLpjdN
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bb64c99d2fso8017275e9.3
        for <linux-usb@vger.kernel.org>; Thu, 10 Dec 2026 06:21:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796912482; x=1797517282; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TFUzpQjxOH0e/YOdQtp1RGfQoeAW0PS1Qi1p+CelUFQ=;
        b=VMLLpjdN1gjeMG+jOr/obupijte/Et88SZ9RJA39iKWCJKzCRHf+ya79ih0v7+C+ze
         crjYlTc2QXE+Uf/CiQtQr6vXqRiFLEphfgrIpiuUmVoGiPsI8cie80MAYBQE67OZ50Vr
         UnYC/4lBVf9u65axr+wnGHwUy5sT1LndeYbQOWJPnKWA8PThF+IW2SoSxzjbX+6g0MjE
         vTVcRo9LXJTI0M0mGBgXiXeFcew31oB1aY/rAEBGh9FUqfYAtg2/EKAUjDlOo1IlkP2U
         xmQv8zdUxXMoGHl4ZwugkUk5ltk/vOwx741GZppf1JuzRd4quaDtqzHg+pnFkn7mKz6c
         No/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796912482; x=1797517282;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TFUzpQjxOH0e/YOdQtp1RGfQoeAW0PS1Qi1p+CelUFQ=;
        b=OrvEQjwK+GGOtHZIimHsKZ6TYgjHlTNEEh3IUGXUDIjKuVNnYaUn5dIHH/hhXUYB1r
         wWjGuDsm9U/1neCt7JOI9KeUvQddJH6g0b4Mymitg9F+5GyoDR1UvbZ25vPDkiD1ZOhF
         +ZWDMDIGLON9VF2Juu3pHlxwD9XwFdybJDjgIgDStDg8MilKA1lZKoZaQb3IsWyp3Rmp
         vYHVVhFy+Dew9Yzl6DnyJKy4SO7BS4LgUKITpZ0rXIFLBH1jTzlfaupg6B/SFOfq5wLW
         tUHcUIqiwWu6EjSYWwEmX1pBP8yif7KzcERiuMCig80MxEEgNMXp/rU7pV1pJfKqNEcM
         2uMQ==
X-Forwarded-Encrypted: i=1; AL+hErGsHoV2/SdkEJKNTHnTcTnMxDlz5tfnCFtwAKBRZ6mXxw7DOc02mPlRpIqgEDMOxFxm6UuKthF3hi4=@vger.kernel.org
X-Gm-Message-State: APuU4Z9wZjcgP0KQMZ91bnzBh83/wP7xcje3T2mnbjZOjhzB/50K42ZV
	dVWQfWZDIGdZuO2kDnYxzGtOW10mo4kqNtvViM+RPtgorI2Q55JePoCW
X-Gm-Gg: AZFdTZf+7pZADRM2jAPyL/VbP4zpIEW6G/OvemPHhuBMXnvIpmNGYyNmtFzIQSvfxzF
	sZePCmRglY2EOPliHpwziu3zRieqEi4/zMLoh3LA4Ei4CFhYdwTLFodQQxwjMgT8fIi7tBtE79C
	+O42/I5dcOSF0zkeZSqKjXE1C3W+vZFCxnaGYfAe0RLovcOw6aGDi0KjqRYGi8b7u7ZSrsMbko3
	1A6NfI1Ckzu2q5ka5gwgXwLS5XBzX12xaStCfxe+IwPFc8VgSdTYh+jPpBZ9Vm1heBHT+9G4lKd
	KUd9WoxSMhu4WLrKvD07K37Z9k3V1wo/uNCtqMCVCTo22dysRKPn5v8Ojb9UzTU2qmvxDKABFz1
	iPAoQy51imI/EvzboRNOh+d3cP0//9OxoRApA/MbbVghD8nLiKJDafw3LQ9IBn2qorgPqQIhK0A
	6+wemiIQ7HdZAz6vt9vUvg9FS9xiMZ+5O8iE8NTiNdnQmphHyytUn7HhF5tx5weqy+Z/yKHWUrk
	dH5wu4sD6XwIjQwJyIvP7jAEp64A8Mq+3xzzL/Q7/YMFa1TkY+AmpKG3Ijm0ZUQPRgF62MRmM6+
	8t3yQ2UVjGgd4hQla/RoZooQyJSnPz7/wJQfjzuEqNhfXeyvo//amCDAPeE9Nd9aASa8ip/pbTG
	B
X-Received: by 2002:a05:600c:19c8:b0:4bb:5dbf:af06 with SMTP id 5b1f17b1804b1-4bc0ed2802emr120093225e9.9.1796912482434;
        Thu, 10 Dec 2026 06:21:22 -0800 (PST)
Received: from [192.168.10.105] ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4a9c31sm59389535e9.5.2026.12.10.06.21.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:21:21 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Date: Thu, 10 Dec 2026 14:20:42 +0000
Subject: [PATCH v5 02/10] dt-bindings: arm-smmu: Add Halliday SMMU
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
Message-Id: <20261210-halliday-dts-v5-2-43cdd5b695dd@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796912470; l=1185;
 i=lightofmysoul@gmail.com; s=20261108; h=from:subject:message-id;
 bh=qI1ANHLFSThX6wk6K4wL5yRvpsI7T5zO0ukUGRlM6/8=;
 b=XD+2EFeW2/yrHC52MI9/zGDhIyPvQ48/Ucj+bpbvy2Yh6nulGkGxN8FTSfgk+0MLUBF5GITIv
 spUZUHs5iGgBlVhLcjh40xoU5qf8iRGDMBYgTMnoGoGt23Nn8ONkzL0
X-Developer-Key: i=lightofmysoul@gmail.com; a=ed25519;
 pk=jeRUlfmkhE53CJPoeIIXgu7rTE0ybDRH0HQrEwbydzg=

Document the SMMU-500 on the Qualcomm Halliday SoC.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
---
 Documentation/devicetree/bindings/iommu/arm,smmu.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/iommu/arm,smmu.yaml b/Documentation/devicetree/bindings/iommu/arm,smmu.yaml
index 6748351c7812..925afa8cca8d 100644
--- a/Documentation/devicetree/bindings/iommu/arm,smmu.yaml
+++ b/Documentation/devicetree/bindings/iommu/arm,smmu.yaml
@@ -37,6 +37,7 @@ properties:
           - enum:
               - qcom,eliza-smmu-500
               - qcom,glymur-smmu-500
+              - qcom,halliday-smmu-500
               - qcom,hawi-smmu-500
               - qcom,ipq9650-smmu-500
               - qcom,kaanapali-smmu-500
@@ -629,6 +630,7 @@ allOf:
             - enum:
                 - qcom,eliza-smmu-500
                 - qcom,glymur-smmu-500
+                - qcom,halliday-smmu-500
                 - qcom,hawi-smmu-500
                 - qcom,ipq9650-smmu-500
                 - qcom,kaanapali-smmu-500

-- 
2.56.1

