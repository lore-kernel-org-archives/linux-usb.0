Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912488;
	b=TFio1SB6gEa89KXOljVuAgoHv6Du7Bbst2BiZSVS47x0IGoj1i7sx88x19G2xDtFUVaA
	 vx4LnFkwWBZeZWTL3WhNk/IG1qCGKrR7SeDVh6KwTfxbzmpA7YuReDBWO2zmch99KNZ/q
	 s/sAjEXQg3U7Ozxbm+AZq1NgSj1/yzqEIi8MYrh2EaXi5mvmcLbEQhphjUyLUt2VXEpLt
	 WqmSRU3F7hsEI79qa9J/HmjI6UyXoSI++zmp5Ayza6/g1XFOhfRxafYFqZPqv9byZjMl/
	 oWiGqxDpJZ7Pvx+ElMHtSz5+D/oNh1Dw2kIHmQAx/WGGwc2EvzzlYuVai+yMVj3dqRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912488;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=B5MPFshmyNNb5frNlAfFeB/EX4s6XS4WaRNPpkFmhEc=;
	b=zyuM7tgkC+98F9zHPFcbmhz09CTA939G+8a9YPpCcJHVaDCHoErxcg7GN7a1ZKHArf2P
	 Gg1Th77Kb2pq2g6LG5mzIsUDPvwpYLIXsuVJG9lvVdY/o4gJQk04HS5FDa/KXqd9MN4SQ
	 DQrUVS7bqOoEenaEIyQB05sezVtnvTvfv+g3Qp+jxpaWSkk7/lpzwgXaGHuxME72hx+Py
	 BEKOX+jJyXnfufjGU8/jIGLJb7QaZysbmm/rcLRVSVp/RIca0dpgz7/u2qMqW/+9e8xMx
	 i4fLaG7msFd2gKUDUuj8nCdp4BLQ3nj/9nHeBj7vD3rEzJSPUEzFjiMlwR9IPwA712g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CT3F78KU;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C17B8606A68F
	for <linux-usb@vger.kernel.org>; Thu, 10 Dec 2026 14:21:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C17B8606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CT3F78KU
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so19221325e9.1
        for <linux-usb@vger.kernel.org>; Thu, 10 Dec 2026 06:21:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796912486; x=1797517286; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B5MPFshmyNNb5frNlAfFeB/EX4s6XS4WaRNPpkFmhEc=;
        b=CT3F78KUN7w54BC1FkFOL9rNrRflEsce3f1t6ZkkNkLdUM60MEpm5+0YNMSt4rxqX/
         CDVW5QxysHhdHf4YVAIO3382u7LxzrUO04TU7UQ2D7VBg7CvQUVpExYwyFzlOqom9Wdl
         /hWws1z8+xuK4wMJ/UdgPMM1Y03SK6FWW62ARf7XzOxzuvdHGkPB6KL0NrVe3uq8QJV+
         2oZ8R9p+ziRhDGcHHMrUubbbfnktoJDLxPzHL3QKJ72uvNc/+Mz4D92q3hB3ZaqzEJeA
         0d+kxLZJOSS4WXGE1WCOC2Gr7/Mv4epaLXhr3ile8xSUaQQ61aeJbeCgGnXy6MHfR+RZ
         u5eA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796912486; x=1797517286;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=B5MPFshmyNNb5frNlAfFeB/EX4s6XS4WaRNPpkFmhEc=;
        b=aiXTCZEvau93llM8lC5Uu4TI1dSsqc4z3mfV8WjwEsBv2gftsiLgAapyIkc+i6t1u/
         UTEMYYpNzJwrV0+gfLPT/LCLORq83iALalJJHzkHFmg7coed3J6LmEdcpzR2WQrDs7Nm
         reWkyp7ZJQ9CPsjnAWPKpGRP1rTsWpV4iCKJ0SOojnPbveSmB/Uc8nUEOri5ptjuNPIg
         6Z6LS9nlrZdY0JkSK6NsYPYiUfXr7B5RzQtS6OeangQ8d4fcMiQC4LYhvOD4CE5PwRBy
         cWIN7D/lII9S1pj+FPqiGQ44LcYe0i5+TiIeBIyRuUvrwQLaXwqW3xcJPETaih/luYz+
         aTSQ==
X-Forwarded-Encrypted: i=1; AL+hErGpnngh4M+OWxDZBfr1XCuTUaP5YiUhSp92Y6pkuuEG01eZfyoNpVsYP6ISZOZ0WBpi4aaKC/8q+Mk=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Au52BNJ8npJdaCLdxNZrRWjwmJN20cuyQ/l5BkvnfI/e5N8YW
	1pi3Ho23W3yELLq1vyVppQt8RQ2hxIGvjEjE5hQFeXiikhRPVbFt8v0M
X-Gm-Gg: AZFdTZfxaWWcwM4/hh9+9pQnenojM+iFTObbDuVudzr82m5tRxEZRGIKbc1+Pd1hHWB
	wnEwY0S9aApXCQWGqis7XTGTg4GdjfzJHcS2szcKN7dRdfellB99lCfc1B5GAqF4DkwYCJvMVK+
	rjCZZrKvyEOQiz/2VGe/5W0zaudz1C6uCTr2ZoFyCxQQdgYO2/lOqPOuzKpAa/QoRpZdKvsuoUH
	jIt2JU4Bs0WEvvZLEHgd3/JBB5YZ3bCQqW7iYFVKzGXlMNSWc49SNCCdv/w1Jjv45k3rCiaUWC7
	NERmLIpSBt9336isn7uHYBBFxs47/Qwdl+nd2YamStmewTPpGPkWkkYjpUIz3pUHdIvYNK7IWqH
	W6Wd3lAItUt5YPVFoFtai/TIVUaqtG9lw5uJ8Ceu5B1s2gswjch1uOU1/q3zSSJjWERvcoovDMl
	kc88rKYyokBaI2UNyR5nFory906V6Gnmi5YWrbTwXwOXjqgUhi/bShTC76euh7P7xs6rrDdquTR
	CeaVZ8vxa5QFg+Hs4Mug3CwJsdve7D9OAzwCXUk8rYYalxsQxT1hJN2/VugYbAnE38qL1pUPd7X
	0Nbo4GwJpPOBqCUipWsRlYoKu3DNlYjjGiMbr9sZAt5UQ6uOHJSnipRosMQYcE9X7wkNvyU2zel
	M
X-Received: by 2002:a05:600c:3e14:b0:4b6:5dac:b61e with SMTP id 5b1f17b1804b1-4bc0ed34192mr105093825e9.32.1796912486172;
        Thu, 10 Dec 2026 06:21:26 -0800 (PST)
Received: from [192.168.10.105] ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4a9c31sm59389535e9.5.2026.12.10.06.21.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:21:25 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Date: Thu, 10 Dec 2026 14:20:43 +0000
Subject: [PATCH v5 03/10] dt-bindings: usb: qcom,snps-dwc3: Add Halliday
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
Message-Id: <20261210-halliday-dts-v5-3-43cdd5b695dd@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796912470; l=1362;
 i=lightofmysoul@gmail.com; s=20261108; h=from:subject:message-id;
 bh=T6Bx+QgCplBIk44s1jvyUqq7jPtQUkU1NFN4lnle33E=;
 b=O1gySPIwtLowUedpMEFlN/aH6fNi3Ep9NiN3pyQC847Hdb5s/0i79f3A+vAMrS48nZIf50QtX
 D/TPyVjuUQ2C9PoFYD8K98j4zJ9BOaedvF9nhGpbDPZGFIw8qjycwaE
X-Developer-Key: i=lightofmysoul@gmail.com; a=ed25519;
 pk=jeRUlfmkhE53CJPoeIIXgu7rTE0ybDRH0HQrEwbydzg=

Document the DWC3 USB controller on the Qualcomm Halliday SoC.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
---
 Documentation/devicetree/bindings/usb/qcom,snps-dwc3.yaml | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/Documentation/devicetree/bindings/usb/qcom,snps-dwc3.yaml b/Documentation/devicetree/bindings/usb/qcom,snps-dwc3.yaml
index dcc60562c585..1aa7a35ee226 100644
--- a/Documentation/devicetree/bindings/usb/qcom,snps-dwc3.yaml
+++ b/Documentation/devicetree/bindings/usb/qcom,snps-dwc3.yaml
@@ -27,6 +27,7 @@ properties:
           - qcom,eliza-dwc3
           - qcom,glymur-dwc3
           - qcom,glymur-dwc3-mp
+          - qcom,halliday-dwc3
           - qcom,hawi-dwc3
           - qcom,ipq4019-dwc3
           - qcom,ipq5018-dwc3
@@ -210,6 +211,7 @@ allOf:
         compatible:
           contains:
             enum:
+              - qcom,halliday-dwc3
               - qcom,hawi-dwc3
               - qcom,ipq5210-dwc3
               - qcom,ipq5424-dwc3
@@ -573,6 +575,7 @@ allOf:
           contains:
             enum:
               - qcom,eliza-dwc3
+              - qcom,halliday-dwc3
               - qcom,hawi-dwc3
               - qcom,ipq4019-dwc3
               - qcom,ipq8064-dwc3

-- 
2.56.1

