Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912498;
	b=3I9EBqDJODZxow0sLtdgM7hUuVSVXTWNo5VuwEV8vFqoc4WbqUJE1t+jvnSaF9WQGtiC
	 ZaliYYm3fvqfojO4rX/Q5397VHuZ3UT90UMtviJN6yMWZcfWelu+D0pDsoPBTwyDIGr5+
	 rCdNsWmqvYvFR1PezA/BibNAVMRrZm8rQvwZOEM9RK0HPRl04/GHkOjp13Cj67XbgFv+4
	 PYIjUa01CBVZqHLFer8Q4qTJZiHzT4bBIvpJNYvEreQ349ra9gz90vtyAxIDcwEpZLrM6
	 chi3B9lnZniuJ5agmPUncltQZ18FDSWFuSwlbE713XAstKJkfVDE/E4cjiQTqbXanVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912498;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=C+FB9qQkQiUEgrB6mLd+Jt7nEklo5eLW/2uiK/Xel+Q=;
	b=tN/8/wq6pMNxdC2N0YulUF1iGUvA6qiYbwM3Ye4tiXpJxvZy87Od+OkYLkAO5hNtsfFe
	 BEy0ZGurokPJxKFdQ0/WAOBNNsiZKzzdbXfs/pXKsEWRkQ9MdkcD4WCGt3rR6cph78Ppu
	 52W3r3WnzeW3XKlMnFVGcVhR9YpZzWpkNAzWnQfmDfMtykTYJfrXNWPxMPXbw4ZeYPor9
	 M27mjOHmjp6v44dnNtG0sIdS9dbMgSDVjXhiZK8s+GhPhaS/R255mZViOyFRPkMPOHK3J
	 2LVh/fU3Jzb/9ARlwZZLlGufRVKWwaVT8yF08YYwC1eAr++nymxGfxhldEIPyCzEc2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C+QjHNyo;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A4F2606A339
	for <linux-usb@vger.kernel.org>; Thu, 10 Dec 2026 14:21:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A4F2606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C+QjHNyo
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so6779305e9.2
        for <linux-usb@vger.kernel.org>; Thu, 10 Dec 2026 06:21:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796912497; x=1797517297; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C+FB9qQkQiUEgrB6mLd+Jt7nEklo5eLW/2uiK/Xel+Q=;
        b=C+QjHNyoXam4LYs0FO2Zz+LZircCytaTaE2eqRtWcWWDe6UGePyWLmrjiZIutbP4/Q
         95gaxWcDIAFJa+o62GGMlHPlhUYtKZfpvPUghUvBsR0RC81s2lP2M0DBIDdK6hzsYf94
         QEt9ffc5qhkV6A2rsuZO4mu8KXf3+lqMEhGHeaj0u1nnFzlNfLqJP2VrE0OZZ2L9Xs+z
         3hRDnEVgrazomrMzF9EN8SzrVtRxlZDWb7Y5oAJeaEOiUj3FOwJmF4z6S6kXxlGuys5R
         hj1z6afLZFJG7wulFd46CjhuCQEdxWcAN2TZ3TP4y6jf1SOsVC9Yf6fInokeSfQL3aa3
         zEHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796912497; x=1797517297;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C+FB9qQkQiUEgrB6mLd+Jt7nEklo5eLW/2uiK/Xel+Q=;
        b=UfJGlNv+IvtVRKzA9DpWy6wXcrJPeIEljtvTWiaubQatfjgM9QGOl/G7ko4xBqX2Td
         VjHIxxYhWSDZ8iwNFubWQgPLlQK+H/zVmEj5fwbNz/bA1sZWkBuaasi+tcZSnki8/cA4
         CG+vBYLURWCFxHormOZWUHa0JJmhVaC0ZEGz/eCLpxrD+9jusDKmBKXphrGRijaZbbti
         tfafHFvMET4eg7Yldega1TWf2CKrMdlW2yF8zeHXFGazl3dgJegxoH91DgBcXYt5Pkow
         rZ9wXgyosQ6OQKRjf99lS6vGvoudhdGNqM4GqzsYL5N3pduBpltRMOFQGdRJ+upWN1Zb
         7cew==
X-Forwarded-Encrypted: i=1; AL+hErF3QeGstwN41cpV5dx2zb6PfVXec4nkGXZKWX+zbvHPtucKBRYtxi5kUywQyyd1WQdCFtUQ/y4EEXk=@vger.kernel.org
X-Gm-Message-State: APuU4Z96nAIauO2V1ndBWPFlnZHoxC0iFpsV/cYdwaN0LaazafnPZhqh
	xHtwIYhsPJxcKbCdUnYtewHz8f1k6gTs4svfFGl7qvVgIZOXgoV7SjN5
X-Gm-Gg: AZFdTZdtEVTkPdNnxi35S6t32UjOAEWl9e+7AURREDj8VXDmJs0iJE10RiH8qNx8nqH
	UfH1ER5iANX1q8mz4PhZ9sqkB72V4qlmop/++3LSAbXI3k8qzyWDWyr3/T5jWsyk4uV0tVKoqBl
	hFhEB9mYQ+WvQSkRSbFveeUe3Dn9SftmCwOam+OB9KmGdqEZ5RDRjNlvEj++N/7X+8RDN6gx1h5
	8MHXA07USG5rmKbVmaBU/9VukJMufDq4zG8WLLGeI3ar9cWVTlOy/lg9WkjrRIfbU212zP5Y1qm
	/kR0Ze3ZWa9id9qCM+c7YoXJdrr/uNWMX9Ja8Wp5oTZPnwlO/bOiZoshuUe0dZfjj3gyBzXqTYe
	NP0DGhnOFmNWwHS1irvbTa9Hhz2Mm/lZz+bPq2L3YIGs4E9KRi2eiN9cgu8NKemMhy1co1gP76u
	8HrX3rnPj8Qor3RSJuscmBNSina3vCuuBpCcLRE9nxfJu73C4b84MJWciHQ2SDx0NEjmVFSd9Iv
	WoW7+2tO7mTagTmMW6F5F+MYnSkWkx9OSyWaXLo8K+juxH3rPWnYNuHyS8+tP6lvYc+d5G5npfx
	cWyw+NnJfRhVLt+KPai2AnfeRzhjuxi3bqlL6RHApBClD5z13T2xhGlociZ/IHBoN1DI1G3O2wy
	tJlf6fcUXlZdJFwhhcRCRhg==
X-Received: by 2002:a05:600c:8107:b0:4bb:aa4f:c022 with SMTP id 5b1f17b1804b1-4bc0eccb770mr115312895e9.2.1796912496658;
        Thu, 10 Dec 2026 06:21:36 -0800 (PST)
Received: from [192.168.10.105] ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4a9c31sm59389535e9.5.2026.12.10.06.21.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:21:36 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Date: Thu, 10 Dec 2026 14:20:46 +0000
Subject: [PATCH v5 06/10] dt-bindings: crypto: qcom,inline-crypto-engine:
 Add Halliday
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
Message-Id: <20261210-halliday-dts-v5-6-43cdd5b695dd@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796912470; l=1025;
 i=lightofmysoul@gmail.com; s=20261108; h=from:subject:message-id;
 bh=Gx6+oorRYQxdJ88+wpQwCGVo7rFRDE93IJC+jVTJI3c=;
 b=vHyrGsk8Xs5lXX4jMu9nh5UixIweBLHnMc7a5tiyvLVlsp/HQWXzPE+Xg5c0XnR2vmx9cttVU
 EQnauaOZ+8kB8pyGeG1XUdUJooBllDvU0xQYYE6QdPLUS2OdrrkToME
X-Developer-Key: i=lightofmysoul@gmail.com; a=ed25519;
 pk=jeRUlfmkhE53CJPoeIIXgu7rTE0ybDRH0HQrEwbydzg=

Document the Inline Crypto Engine on the Qualcomm Halliday SoC.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
---
 Documentation/devicetree/bindings/crypto/qcom,inline-crypto-engine.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/crypto/qcom,inline-crypto-engine.yaml b/Documentation/devicetree/bindings/crypto/qcom,inline-crypto-engine.yaml
index 51068bfc7af6..233edc9afcd5 100644
--- a/Documentation/devicetree/bindings/crypto/qcom,inline-crypto-engine.yaml
+++ b/Documentation/devicetree/bindings/crypto/qcom,inline-crypto-engine.yaml
@@ -15,6 +15,7 @@ properties:
       - enum:
           - qcom,eliza-inline-crypto-engine
           - qcom,glymur-inline-crypto-engine
+          - qcom,halliday-inline-crypto-engine
           - qcom,hawi-inline-crypto-engine
           - qcom,ipq5210-inline-crypto-engine
           - qcom,ipq5424-inline-crypto-engine

-- 
2.56.1

