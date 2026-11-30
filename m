Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796046390;
	b=1fNjmQGP6dJb0zpC1C8AFw4Bg/P2n7maOCV9R/3b7OGoXDkkGnUtfldP49RtB3zsCM08
	 f8JkOl0j7mbb9DR0j094ZVyMs27YJRJQqPPwQkUHweZav5Hsy2QieCL7rzWJHY3wjYHIb
	 TYx/C9+u9u1qGIABklRMRyUdpI1WeuHk9LJlbl18MMaIf/VG0LvnXk02FwrNGepiE3CD4
	 Kiji+6wE2rJGp5j2XJejj+Bb3dSktbW5opHrjCHxDxsaI1DnP2Gy8EEWy6vg9FKz+/s6U
	 VVeU368X8/sPBVq74stioD1JLJYfMj8InvA1HJnsaU0AFbzcmBwlz4n87h5c+6qV6qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796046390;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=drwleRdoQE3pkKiq8NvL3TA0ZreOLUUT7TR68lPFDhc=;
	b=i7a+G/ehXaAQ25I02GFJDGUtpO4cmjIzn3ITPzwUKK4dNi7bLWcs2LnUaFP0gZy8/W70
	 q2rxsmkGIUfyZenPFeLnVbFKHn7L7WLcXJ4qWSqR+rCgzY0jZNF95bKuG8hrnA41OKYO1
	 uESj7mGQ9PyHB3vvm2zn6kQOmwelURz3vxzuXFojTfmkcyr2RDhzzZL6ZMQcNU/nQqGQK
	 UG6dPjo/jCKwx27IPyNdr0clXDmLTJB/hDs54QmHAE0OJ0umF7egBBWOujEAG5zI8qDm3
	 T/MaaQBNKvFwOZ0Md6BD6Ok3Zww/8H8KLYFLZr4Y6FKKNN+4jOmpUpsD4+1e/on5dxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="QyYs7/zJ";
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1208A606A681
	for <linux-usb@vger.kernel.org>; Mon, 30 Nov 2026 13:46:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1208A606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QyYs7/zJ
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bb702a7548so95484935e9.1
        for <linux-usb@vger.kernel.org>; Mon, 30 Nov 2026 05:46:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796046387; x=1796651187; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=drwleRdoQE3pkKiq8NvL3TA0ZreOLUUT7TR68lPFDhc=;
        b=QyYs7/zJHMyLQMp+LKAWIUiqwqm7YpQ3szrCbqcWdUeM3yMhQtrUQdGTIq1ys/QXlv
         xD5Wf41LHexgOtzDS0ty870ih8FRUFMGqmElqdXgRzhUq0TzCqo37UWPtLsnSTINibFz
         q4jbTEKqHXM6tPKN3Pm+M4Kg/yUTPwYnhdi6o1QzxL42SYMrJDAddYoyPJWbfgW2+yDX
         G4yREFcd0UruEPBX3T5gdDKijDbigNEYjW0LUDUfzaScJ6ZBEbREQfJ8GYEi/3MpICvb
         eJNlkgpdKrMEgcGHBMyhvxGnx0pFc6uv+F9jX55S3zraCX+lnU9pdvRPOkDpo9CETKsz
         DHJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796046387; x=1796651187;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=drwleRdoQE3pkKiq8NvL3TA0ZreOLUUT7TR68lPFDhc=;
        b=uYpeVAMaf1wFdefd74Gq5VdCa+o7NmLxKwH3rKYSRSyjOJC+CaADDkTk2golSw1cQy
         5AwQ+yjfPHW4ZO0qGMpd2ndcu514PGTYonNnFwgsULPv6/OtT9x0O+3CoZP08qxlaFBn
         SkUOYPJ81j4rIQXdQvFGGAifv/grSBeiQBMXK/7WnDJvZEuOShzvRId0yK6vQ7p+Irbn
         J5GM7pEJi1Fl1s0EBt09P31DZzTlUOoAtBqlMIINOpNV8mVxyJbIs9ockSSl9HY+GBFh
         Gzwx2gd/56+BjxO+abGD/4wSTCV6QcHJodrsmjBe8YqAKaHkVUE85EktR0MH9RpAiYAs
         2F4A==
X-Forwarded-Encrypted: i=1; AL+hErHy7p5XGIIDX3casCGXifTP1s+IaLNeTeMj545laktANjBDp+GbA+ndsHOR9DPho+y0Vvy/evWVAgU=@vger.kernel.org
X-Gm-Message-State: APuU4Z/2QOIS/8Yi3vSvUKcKlO9uGv/azCmvzSe4BYF4ry7ekfqiT8Mh
	UI+KsUIis+HdrJDZqt6JHXY3otM2TpQ3Hkc3GOngkHom7kSwe1vTCEX0iOHksIEKYjc=
X-Gm-Gg: AZFdTZcY8r7hhib2rxoBbFhFLT+2ACXMcaEQze5CICxP60sWV1KDlRGgolSK7sICn+1
	gd+EXQjdD4TnifG21vPp2bje1S4l+yVFy7XylFEPE4L971EfyV8qJ6Aeqe4UlIa2vCLOhPSXJEO
	qzj3XbGsndmjaIIajhBj8qEYWjwFo7peMZaJKZL6WLqAmYk78LtuMHs8IwFdsYLWAwoYPwpC54u
	5obTikLgG0M3RO2WkVkFCc+yQAb1O5OQrajZzzwtsDpBWm2sMukAfR+TSEMt24wYOZGFo9ozjsq
	vqXAYC/3fqZyEKpp08eHwneul4ICo+3Dc8006oCsx2yr1GAJVhmzLqvvaUAjyzDhPKeMsxGyNRo
	tfJzzSDIsb0j3PAha9cqCIKKTtozKUOT7BnLmpBTbA/ge1TwDf0gu/+v2VDpdL3RUcAlXqi6JGr
	LCUkXZbm8g75ea2tT/ytTh6BIOLSty3qij7e1MDOKVZ771LPVkTK5f1RvB9Pj9dCJs035zpxxdO
	fK1WrjhVMKfTHBcCZsbkWl5U8PAgitAWCyWPHuOW4ut4mtBmf1+bH2ztXmTnpbPw10CcgHcnOGv
	enmLP4TT+MagmOeDjNXS2iimsXsfLgwu3xyQ6Q==
X-Received: by 2002:a05:600c:46cc:b0:4bb:6f41:399f with SMTP id 5b1f17b1804b1-4bb888236a3mr695890895e9.24.1796046387490;
        Mon, 30 Nov 2026 05:46:27 -0800 (PST)
Received: from [10.32.31.199] ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab9cf005f2sm54102610f8f.45.2026.11.30.05.46.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 05:46:27 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Date: Mon, 30 Nov 2026 13:46:15 +0000
Subject: [PATCH v4 01/12] dt-bindings: interrupt-controller: qcom,pdc:
 Document Halliday PDC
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
Message-Id: <20261130-halliday-dts-v4-1-8bd36ef89b74@gmail.com>
References: <20261130-halliday-dts-v4-0-8bd36ef89b74@gmail.com>
In-Reply-To: <20261130-halliday-dts-v4-0-8bd36ef89b74@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Robert Marko <robimarko@gmail.com>, 
 Guru Das Srinagesh <linux@gurudas.dev>, Thomas Gleixner <tglx@kernel.org>, 
 Radu Rendec <radu@rendec.net>, Will Deacon <will@kernel.org>, 
 Robin Murphy <robin.murphy@arm.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Wesley Cheng <wesley.cheng@oss.qualcomm.com>, Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, Bart Van Assche <bvanassche@acm.org>, 
 Bean Huo <beanhuo@micron.com>, Stanley Jhu <stanleyjhu@google.com>, 
 Herbert Xu <herbert@gondor.apana.org.au>, 
 "David S. Miller" <davem@davemloft.net>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Viresh Kumar <viresh.kumar@linaro.org>, Amit Kucheria <amitk@kernel.org>, 
 Thara Gopinath <thara.gopinath@gmail.com>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Georgi Djakov <djakov@kernel.org>, 
 Sibi Sankar <sibi.sankar@oss.qualcomm.com>, Ulf Hansson <ulfh@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 iommu@lists.linux.dev, linux-usb@vger.kernel.org, 
 linux-phy@lists.infradead.org, linux-scsi@vger.kernel.org, 
 linux-crypto@vger.kernel.org, linux-pm@vger.kernel.org, 
 Stanislav Aleksandrov <lightofmysoul@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796046378; l=910;
 i=lightofmysoul@gmail.com; s=20261108; h=from:subject:message-id;
 bh=TIEe9N/cyAzKgpuoZBtDZhrBfZnBIMsVZBId/jMf7sU=;
 b=rEZ5A5Jk5Y9C0QCucITkftTgHHuBiyDror+kWFc+JuROQgIjqiU2Tg8C1IW9iSHBqIcPc5aWs
 qJBrw/KbYMgAMRWpV7z1bXEpS+hLB9XOboXJ2MSae4WOU45Mb7gbYiG
X-Developer-Key: i=lightofmysoul@gmail.com; a=ed25519;
 pk=jeRUlfmkhE53CJPoeIIXgu7rTE0ybDRH0HQrEwbydzg=

Document the Power Domain Controller on the Qualcomm Halliday SoC.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
---
 Documentation/devicetree/bindings/interrupt-controller/qcom,pdc.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/interrupt-controller/qcom,pdc.yaml b/Documentation/devicetree/bindings/interrupt-controller/qcom,pdc.yaml
index 8401d3b48e0f..cf20041e86c8 100644
--- a/Documentation/devicetree/bindings/interrupt-controller/qcom,pdc.yaml
+++ b/Documentation/devicetree/bindings/interrupt-controller/qcom,pdc.yaml
@@ -28,6 +28,7 @@ properties:
       - enum:
           - qcom,eliza-pdc
           - qcom,glymur-pdc
+          - qcom,halliday-pdc
           - qcom,hawi-pdc
           - qcom,kaanapali-pdc
           - qcom,kuno-pdc

-- 
2.55.0

