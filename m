Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912502;
	b=HC7OzSY+R0BIzfwFLQudteBXiaI9qrSJnrRD/BlvLaeq3UlsPSogy7u6fVdKBI3XJpaf
	 lPG81N1a09n/qN9yVn+TtIhs7itJu78s3Edx4ZsqLrrAc0FUV5hxAcCNA86OvESfwVBZA
	 Q/i7OkrU+r/MTSKOBNYbzhXxYLtjDUuthQB2MrBhQyLq57jIftrNcI+Uoz0EGHzb6OrKG
	 +d6pwA8CIjKC/Z/kjy+oVdELXHUTT6OLy7A6aPieOFqz+H7KIwuQAo79gwCNiwy/4t7jL
	 vTztknVHu1ze0kLQMLJgYtl0uinx6fa4VSjPf7stDO98sQq04QMNH+uFqogiw4cKlTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912502;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=nXLN2CZC+bHtRKJnQMzu6RTUr9eespvOBbcrHpwzrpY=;
	b=VVYbuetxMatHhHnTb06gWaz5Tr8GOQT6OG5ydlc0wCPC3gEt15QEKTMbJUHCZz7z5Xky
	 VYfM6qj/DLB1p261RWGXFVApxqI60oTdIMnhY7w9GjjnzUH9ObZ3HTg+c5L+4F9zWT2HR
	 4yarIr0s8Ac93KgnzenwXnoZf/I2aynwsnGMUQQWXwCSt/qK+B96P1lqv+2rOq1wcwhV4
	 W5PhTwgmgYtz+Y5+dX51hAEFIz7p5SFU1bceIvsXo1gCdN+CAPgdfFc+D9B+CPCL8yHMc
	 PQLspvyFySmpgji+yFl7+6NjaXTehvEoeu7yLWrZMwNNVtbo2kp4DPLdCV9ZbmOi/YQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H1LK4laD;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1422F606A327
	for <linux-usb@vger.kernel.org>; Thu, 10 Dec 2026 14:21:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1422F606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H1LK4laD
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so6780075e9.2
        for <linux-usb@vger.kernel.org>; Thu, 10 Dec 2026 06:21:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796912500; x=1797517300; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nXLN2CZC+bHtRKJnQMzu6RTUr9eespvOBbcrHpwzrpY=;
        b=H1LK4laDic13/Ogt9MwApo/ev3oEAFqqeBG9hBUn7PZFveofpRwcYSgqGDRiW4aJEP
         /qdi15xvhKRDZvGO0g9ABIBigoV7bh5Z/aFTSF2JCn7PiCJd/IsE/+eK5Q3TY36qypKr
         mzjM3HnIR/Q1AFAiBD0ZSGSSSZqJVXQ4FF9TrWcVM/843O/+RE511oLwcy/5T+RmLIL3
         Y1EEz5RtffrLrYth44Ho67LB4SQ7M/YJu/ctzSTus5skYRPIFjPiwH1uBt6Z6oHTP94F
         vfT0zfHj14F85Ad1t4kjTtH7YSGKcDSJ09PSWrmQPVtJRN4s3p3jnNoMbcfIoUGmxz/G
         NnYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796912500; x=1797517300;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nXLN2CZC+bHtRKJnQMzu6RTUr9eespvOBbcrHpwzrpY=;
        b=v2xlgmdkT53AvVcY4dZgjDrwfDbptUu2IcpBOvndqh7hGLtBeht1msNv8IVK8jjRWL
         56Y111hPbjR5Ys4uLh1MEpWce65vI+3a1mASX3PDkiIIwJu4Jm+eulB4mWFwxc4fNeEH
         hU3xwM+w/2XKIf2nybEctwds2Gxp+nNeEVSm8f4izWb8XrFQiwZJ5Zw5GH7okqGwf0tE
         hXr3osxkVxCja3nIH3yUIl41VM30ausibNJr2skz8jBFsAImlbeVt/zr2Tq8aThrDHAr
         y44gR61MJAFu8wK5+gfSEkmyK7Aufx+criuALQ+wHBvNLLKiq7G15qXjwISR4IFtHAa4
         lWSA==
X-Forwarded-Encrypted: i=1; AL+hErEYkXm20n08jNbbL/wd+jmMtuPKfmU1jciI/e5PwG0vLQ8BP2cSvVFbiEzynwU8/wrTUBnT8JBGYcc=@vger.kernel.org
X-Gm-Message-State: APuU4Z+iS/2/YBnLeL+7NFpELh2+QAl0vaR3Jg0m1iLTBfbIzy8Q1utK
	9LvaQOge69rE5ET0/ItY8e5ruqbs24ygLiEF3UxCHifNmL6WWzAPj7uu
X-Gm-Gg: AZFdTZfPgKiE3DIQkVO0bjZ80nLOGneF9GOqTBqZsKRezm8jLgp4+SYDXIGd51KdARG
	y4NO5zXaEBbeSM7niH62Uv/cpJHwBvzsCnw1ETp2TwfYRcxeEWlTCjSf7+dn/Y+Si9CybBIMgxG
	Jh/+uGbq6Bbvp3uZfPZd2pCHzK/Lv9938fX0XCCiYhtgNefYxsQtUSPC2pobrgB7XtDmRbT5zIg
	DH+62P/eX3ugmaVB+3oNWeRZ6EbTas3Zk8wGO4AQsuVsdWaVDFa98h1OEn3fdDnWNg3cVJUox0y
	7Fa3tP6BnDTA8c6Rx56S6HmQgcdKPEHAUbipRReRdh0kx1t7SJqroQ4ETL+OAswPrykZ42bXvU2
	JdcGBg+Me66bW9o19wZsFrRATPZxGMHHe0bOGffsXx6XL87WGFMWTWf8bmwMtc0AfIpWakgy5Tj
	ItsFqiZsAruTNcnn8qNluCjxUWR8FCwjKWoQoHRV2/ERI7hxfF2ATkM+U14YPyVLF3k70sAmsc+
	J05dJLw12s6Q5hZgg2i/a/k0QkhnXIKVfRgIsa6FTLNmMMON4RqbsmwgZRITDKqr09XjMRdq9J+
	86c1bJ//3oUBy+824du5RAw0vs26FGnEQUfe2aDuuqWWspV6MU6qqc3EFxvUA+DjRFbWIxi/PJm
	B
X-Received: by 2002:a05:600c:34cd:b0:4a1:f377:5c68 with SMTP id 5b1f17b1804b1-4bc0ed594ebmr115869755e9.34.1796912500459;
        Thu, 10 Dec 2026 06:21:40 -0800 (PST)
Received: from [192.168.10.105] ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4a9c31sm59389535e9.5.2026.12.10.06.21.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:21:39 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Date: Thu, 10 Dec 2026 14:20:47 +0000
Subject: [PATCH v5 07/10] dt-bindings: arm: qcom: Add Samsung Galaxy XR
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
Message-Id: <20261210-halliday-dts-v5-7-43cdd5b695dd@gmail.com>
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
 Stanislav Aleksandrov <lightofmysoul@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796912470; l=2499;
 i=lightofmysoul@gmail.com; s=20261108; h=from:subject:message-id;
 bh=fD1g7ijZwrRNPbW3Zn2XSZeoY07Chjvf/XUSuD18GGI=;
 b=pVUOt4bAdgaS/yQwCVUGHj6IRh9nPk7LnTKxTRrX/nNyJrJEYTHI4o5bJcbkcHL1lHyqK48NF
 X15R9sZS9kvCF+bbRJFgr0MsTsTq9Mp591QRgtaE4f/xXrHCHYWDU9E
X-Developer-Key: i=lightofmysoul@gmail.com; a=ed25519;
 pk=jeRUlfmkhE53CJPoeIIXgu7rTE0ybDRH0HQrEwbydzg=

Document the Samsung Galaxy XR headset, which is based on the Qualcomm
Halliday SoC (SXR2250P), and register the "halliday" codename in the
SoC naming convention schema.

The vendor firmware has separate device trees for rev22 and rev25.
Each gets its own compatible, with "samsung,xrvst2" as the common
fallback.

Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
---
 Documentation/devicetree/bindings/arm/qcom-soc.yaml | 4 ++--
 Documentation/devicetree/bindings/arm/qcom.yaml     | 7 +++++++
 2 files changed, 9 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/arm/qcom-soc.yaml b/Documentation/devicetree/bindings/arm/qcom-soc.yaml
index 179aadc86a9f..9d392329d437 100644
--- a/Documentation/devicetree/bindings/arm/qcom-soc.yaml
+++ b/Documentation/devicetree/bindings/arm/qcom-soc.yaml
@@ -30,7 +30,7 @@ select:
       contains:
         oneOf:
           - pattern: "^qcom,.*(apq|ipq|mdm|msm|qcm|qcs|q[dr]u|sa|sar|sc|sd[amx]|sm|x1[ep])[0-9]+.*$"
-          - pattern: "^qcom,.*(eliza|kaanapali|kuno|glymur|hawi|mahua|maili|milos|nord|shikra).*$"
+          - pattern: "^qcom,.*(eliza|kaanapali|kuno|glymur|halliday|hawi|mahua|maili|milos|nord|shikra).*$"
   required:
     - compatible
 
@@ -42,7 +42,7 @@ properties:
         - pattern: "^qcom,(apq|ipq|mdm|msm|qcm|qcs|q[dr]u|sa|sc|sd[amx]|sm|x1[ep])[0-9]+(pro)?-.*$"
         - pattern: "^qcom,sar[0-9]+[a-z]?-.*$"
         - pattern: "^qcom,(sa|sc)8[0-9]+[a-z][a-z]?-.*$"
-        - pattern: "^qcom,(eliza|kaanapali|kuno|glymur|hawi|mahua|maili|milos|nord|shikra)-.+$"
+        - pattern: "^qcom,(eliza|kaanapali|kuno|glymur|halliday|hawi|mahua|maili|milos|nord|shikra)-.+$"
 
         # Legacy namings - variations of existing patterns/compatibles are OK,
         # but do not add completely new entries to these:
diff --git a/Documentation/devicetree/bindings/arm/qcom.yaml b/Documentation/devicetree/bindings/arm/qcom.yaml
index d659fb000036..3bc66dff8c27 100644
--- a/Documentation/devicetree/bindings/arm/qcom.yaml
+++ b/Documentation/devicetree/bindings/arm/qcom.yaml
@@ -107,6 +107,13 @@ properties:
               - qcom,glymur-sip-crd
           - const: qcom,glymur
 
+      - items:
+          - enum:
+              - samsung,xrvst2-rev22
+              - samsung,xrvst2-rev25
+          - const: samsung,xrvst2
+          - const: qcom,halliday
+
       - items:
           - enum:
               - 8dev,jalapeno

-- 
2.56.1

