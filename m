Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796046425;
	b=g+FHlcsAS3s65ZL17jqGahfX8I1CgVfvm+ieJYw6/VOvo91lc37RA5TTvUGs8R7Y5Vhh
	 QSYd79/PNVGa6mOWpmsZZ0VQr1748O4mOm656h6cowkOOcTnotwBBYURiLQYIqgb7iUi9
	 TWejT5VqvBVGwFAzGgOdnuHiWkbbzV159iofrWVPtf6QJoxQ+D+3Ejz/73qVJtMojOEyp
	 4pNmZ9t/AFhjUA/rdWeV3C8JoQORmM26ERFF49jMvT+5YSP5NtSyF6/klAFrhSAgtTGTc
	 D2+OVGhY51TK3aVWDpEfSGTWrbsrHHB2kAHb97HgOELTFQeAOweaVjsYWFvluaASjDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796046425;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=uAqnpRQMSJczTys8aPTP47KYEUbzo/wbAYQYASV3jQU=;
	b=R6J3dWQHI1ONO20kbTdEbtexyCARnSjdHq00htR0QIpPXqto9V7pNUqisXziOQi5ZXIU
	 FbOSnjKurOSKR0J2OnM3plbS+QUJRBSnQWcMqiKeCKxfgOnPfVB1G2De7zUNzrlVjabun
	 kfUIgjpLOfpRvc15i7foV3b8l9iLMirk0qW+otSFRkrUBs/BBp+LYeEsnQvGCWFQvdhFZ
	 wm6+HwG8bT8xdC8R+v1KT7agTbsvMoXcAK4A8WM5LkwpCcByJVGnqGfPjgxhl+mw8kQPN
	 DZIRY92Ff4zJ/NwNtulHnZjfk1LVUjEBRK83o/sF+ChZ9o4Ndb7aO6+MhohCnDLGXcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xMb4Y66x;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 187C9606A32E
	for <linux-usb@vger.kernel.org>; Mon, 30 Nov 2026 13:47:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 187C9606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xMb4Y66x
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-498f5fa4f70so8875270f8f.0
        for <linux-usb@vger.kernel.org>; Mon, 30 Nov 2026 05:47:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796046422; x=1796651222; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uAqnpRQMSJczTys8aPTP47KYEUbzo/wbAYQYASV3jQU=;
        b=xMb4Y66xLaPkuKCKhkoUZbAZe5Cs6Ij+lVYSIyPeQ8/Y9GZaf8k/1lLC7BVbal/xbk
         fIp+cdtsgdQzF+82Jhern2dNVEudap6WUxbYqRvS8karjE8TCWcajg7BCY8svmM+Oqyv
         F5MWi/2r3BhmMSZM71HcXmxrnT62H2qtp2SlpB0s6W6QqbgDb+cH+wGi65UEGNS7miA3
         Xi4j3nxuJ3j9gGCBfbp7c/W5o6KAyHm82Zh8h6fo1lQB+OUp/m0yMth/5aKRQrDFYcsA
         vvDyYYMWZv/LfkTox5FiF5zr4G+PPlYGoLFKBdRlN5DXDF2DKfQJx5PzoqxVe7zowA5Y
         1Jqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796046422; x=1796651222;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uAqnpRQMSJczTys8aPTP47KYEUbzo/wbAYQYASV3jQU=;
        b=OHPUf0BS8tDtjo7VrMmaWMG8ixrHBcRe1jUFVGpxpE0IyK3e8RSjPWx08CLQO/ympD
         ZYXs1NRzk1Sdkq/oRcLZpVD8XU8kuVezIiaSzKb5l1NQ9KxzpSd2+d4Z7/Siimh2fLsy
         gbbYlXg2DW5eMxVKR5mQqxwD0JZGOKYMxFRiLVQcWm/wIoCLfU2UAPLQjnT9oW+YLZ3/
         knwcjIuXA6fDDwkKVm7oQL8nJpomD9aDK9qn09xb9tQF08dO8BDEODo9PrFLVXWrql7e
         3Jzw3lEzjNyqWrbbigQV8mckulrKXz4e14BbOmZAZi3jrgqzCx9ScjNXl9LV9grSwhuA
         gViA==
X-Forwarded-Encrypted: i=1; AL+hErGozx971zExhoWUgONpoTOmsMpJxygyOpJMsZKh714qllXwaaGKET31Hb2Ok6YIFoGQ4I6UskBp93o=@vger.kernel.org
X-Gm-Message-State: APuU4Z+TQqBWu37s9jenD7VLr3pXvJ/hZUzbV60h0BAlQPpwQIMkll4B
	qHMZubth3g+j6Ja7RGMuAXbO06O01XcBxVewgEQWf3lmR599mkl/Eq5uLwVbvB11IkY=
X-Gm-Gg: AZFdTZecH5QQSguYgrM/GE91Mv7opS7LBKFTLoZvjD8/TLvsC1Mc9XXsR1XxEU420VE
	iQLrKTdH+vFcP5rorbNroS/6ok2vbYVxAtFdaj6Xk+XvLxZnNNkv1vKxOI117Gp7pe1WpHaAnbk
	pgnILVNgeKPmQcKoIRA2XYFZjgmGAkCXNKHp7w8ghWEasLjN5z+n9biwGLot3Bb3392nRanC+mv
	cWw+e0ZKhDHdZhYhk3TySQP/iAGtR/tGJ0rOsGIO4lHS6YRvHebTbKQJmhjM2TNOMe1rPZJ/JPR
	snGE+WBvr9ZjI0i9XTgnsytqocMsaPNFRH7JrmnWWfmuLN/Zjc/rw1qVTKLDzbNYfBgOH2wU6cA
	HAVMnzGKZhqiaq3gnisBT2cpRo7Nqu0Z4NWa4RUnVtcG7sMG0AgdjrrcwxJuvICwM3VAA338cxv
	pJrYnvXxmwR2hvKdVsbj4kskLeENoqmjL3ig9FQSNbUxmTdvVFIeqg12FGO1ybdmPXNZ1Qw+se7
	rmD3XpxazWGReTdE/P1KZAZuYSaOrLFTUIskjIKPDwiun04f+5NJOXaQwEaNTVRCrj8OIKG9qmj
	uSyj3uiVAugCsiL0AWk83IHvYnH7V9SOYQtBCw==
X-Received: by 2002:a05:6000:1847:b0:4c6:e973:cf27 with SMTP id ffacd0b85a97d-4c6e973cf96mr4639663f8f.35.1796046422399;
        Mon, 30 Nov 2026 05:47:02 -0800 (PST)
Received: from [10.32.31.199] ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab9cf005f2sm54102610f8f.45.2026.11.30.05.46.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 05:47:01 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Date: Mon, 30 Nov 2026 13:46:23 +0000
Subject: [PATCH v4 09/12] dt-bindings: arm: qcom: Add Samsung Galaxy XR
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
Message-Id: <20261130-halliday-dts-v4-9-8bd36ef89b74@gmail.com>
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
 Stanislav Aleksandrov <lightofmysoul@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796046378; l=2499;
 i=lightofmysoul@gmail.com; s=20261108; h=from:subject:message-id;
 bh=TtiN7Msc7uTuW6T0CJzI0zGrguODTxw5QIVDsu3TZtw=;
 b=7vFKm49YG3kuRIU+c7x104hKR4ym0Mpd2VKg+GPGDnbFBN4NTwwN8fALzpTNqh3WlCfYOPYn7
 kw4MUx5XP2qCsWm2kaC+E0qjWFBBbPeTvEIuwSU02yxSCXMhuDcBo3r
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
index a7157795870c..3817a52faba3 100644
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
2.55.0

