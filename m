Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796046416;
	b=Ur0bHHAJphFNcRGWSb99p+/pt5lDwKLhTCngTQzygeHH4pd+Wu5MZHsLfhjDY8F8igIH
	 Hz0YPpX+GET3oRi+y3Y3q6Xd3ln4lJNJHA7tDa8QSht2raj8j0GsJqAQDd5MYBb7Q/2wM
	 faMikJn8+WJbq+nuHCjCqbsx162ouuV032amRaxsM1cfCHG+RUU71c80RJBdiAFRYe8+4
	 aOagI6cKeMsXOMPdFi9Ylwao9aMNa4AASiHmkU5yLlFdFXvvD/Jdcs2rYe9FAQuq0VN23
	 KQohtdjSKMxzqKwdowCFjL6SO7i0efx9wYJwQmiz49tEZ4Qa7hCXQ81knGRwCDwFMjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796046416;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=W2b0VXMdCxwEqSCTP3OlO/X4AxL36r2Zoj510JVt9mk=;
	b=rsdA7cGOvTgjGaFigUt+nbameXSmBlFWwqhu3UbLIXuEM3DRUFl/1x1d3nQ8wbs3jmI7
	 ODzvq0Ek8wVRyNyPFJBOgjND0qdM/cvFcimg7mTeKqsL5XfSAhf6CX1qtghndtNtye0vP
	 Xus0HJ6Cm4FCRg+gInU06bQBwJRjEvlIPa9uq3qvlpArkWsaFHv1LDIdAzaawJKSJx3jP
	 6K731jRbWB4bdZGNlBZ+7/JMvwdqcfp7u4HWSuTQdwbUI46YvnAseUkYE3dj5UmUfd6+O
	 IpAGI3fS8Bq+tPlzZSvPhrzQ9SkHp4wgXIGFszqK/AL580q2+sQ3laToM+I2pNUT2sQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B99HA7on;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB5ED606A690
	for <linux-usb@vger.kernel.org>; Mon, 30 Nov 2026 13:46:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB5ED606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B99HA7on
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so72653415e9.0
        for <linux-usb@vger.kernel.org>; Mon, 30 Nov 2026 05:46:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796046414; x=1796651214; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W2b0VXMdCxwEqSCTP3OlO/X4AxL36r2Zoj510JVt9mk=;
        b=B99HA7oni8QsQQCAHaRfz2k1eKq7wQ65b3m3ErEQgjSklqDRw549cAHPJKQFouJKoy
         HquU/LBUHMq0jh8mgDPsn9201UirHo6GMYOshRjJisrT+sJzNSNJ3ibG1fYwD3WiKqad
         etZQ+vUM4CsoLtJTO4+nAKsrhN80LeQTrCxgF2u6Nm7+36jxPDO2i5Q86EtwXoMrEpOo
         7T/feH8PPaqNQDkarSNgJsMGV2P5WU5ouWfg2wZ5lVADY83xzshcncp5LHvS1mTqx/q5
         zkaR6kfiLRhdvoye/oMbXYTrQlocZdgD5+cQCW31NsB2639hbwFh8C73PVIYxVzq/b87
         pXwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796046414; x=1796651214;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W2b0VXMdCxwEqSCTP3OlO/X4AxL36r2Zoj510JVt9mk=;
        b=mOhGBxiSDCuTa+dPmfzhbRHyyW5mCkTuX0jGRd/Jvj/TuOUy2sIDx9y1/VCK+H4ikc
         k9zGQgMA6c+yK7jSx9igV9aQSFrS6GEB4SXDITTlgMSz6EQSOd9rkPkBp9+ABuT+TsaV
         06R3wvX0Wfq1zTJRTifvBI5ecSQeAwzLkAinU4bSMf2fqu/0Xo+dSwN0yeTgCO/a+XNE
         7IpHOqb5fQ/kMi3STETv67JRuoOa19VWLZZf0BAgB1Fwtp/LV0/nNPuYWkdUfopfP5tP
         +tjiV40URjn3xxlRmlcyU9iu/VG1XYER8ZEsgJDqfPwX8cK6PuzSoC4Y8ktUkTZN+QFv
         jl5Q==
X-Forwarded-Encrypted: i=1; AL+hErGkTFLx3jopyOj4gi0fiHelb7PIzo6oOJv1t/lnZ9KAEr6jLbWexXOud5cWIUXRq2BdYkfv+LtSXzA=@vger.kernel.org
X-Gm-Message-State: APuU4Z9hKxAaVSiw+3kg6l2W2iRezJ9GaN125qoNbQ+J77rg0cuJFOa7
	L/XL4pXcZFcAOIIsCMYQJ4sXfPkd4hce9uRd9Vo4H4sraMA/Mh1kIvnjMEJTyOzGO4Q=
X-Gm-Gg: AZFdTZetaYX8Jr+g96mGPJ39yk8xo1UEPnPVl/QRlf1UbEDGdIb7hNEYDdA68/ZrQfm
	G3IkeaqtHVdtqrLNC8hLpBV4HTevXAZnY4hP2oQhUuaURF0YDosL0U4gZM20W+kQs/VsoOZ0vh4
	8wb+d/saYgXZfPorJiDnhFxHzvlWTI/QNIQ9qCTjEXxfV1Qq5NZP5CePl2qk3rXBlxPiBSnz7rX
	TNa05fk/9BlPmj7p1V83yBp1ErzrXHG8Eco9zs5awLx+v8Hj4eXMOARr822ihgRxKxUnSTQSERg
	Y/RosB3Qd1GskCXnjkiMiIeGjVkl3YRFgkSFtE5l/4TgnoCOUDiTWFShvdt3HyYtrW50vyuFgWR
	MZR18vNSHz/GPi9pnyNo2fyjoK1uyRXVaQQQh7rhkW/s/BdEBHTvjKGvEQMCHxrg7KdBhXOcF8g
	IfFVEkl9F+dhQY1cIoGLaeUJl5qilKbFBLwXoqxM+YNNDnYgllF+yrD0XM6V8VxnWfMcG4xREJq
	KdwvAdHatN76NuSAasR05eeNh0BjzytA7k2saN//mbf7hh4gtoZQPovUADVPv4CsmcymJkkmFfG
	AQZcBEV25JCtpreuFddB+rUMxyTx85/Saa2YUA==
X-Received: by 2002:a05:600c:5307:b0:4a3:d327:6ed with SMTP id 5b1f17b1804b1-4bb888283d8mr663214195e9.17.1796046413941;
        Mon, 30 Nov 2026 05:46:53 -0800 (PST)
Received: from [10.32.31.199] ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab9cf005f2sm54102610f8f.45.2026.11.30.05.46.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 05:46:53 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Date: Mon, 30 Nov 2026 13:46:21 +0000
Subject: [PATCH v4 07/12] dt-bindings: thermal: qcom-tsens: Document the
 Halliday Temperature Sensor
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
Message-Id: <20261130-halliday-dts-v4-7-8bd36ef89b74@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796046378; l=899;
 i=lightofmysoul@gmail.com; s=20261108; h=from:subject:message-id;
 bh=Gu7LEPVBsHDlbEA7f0+bCh3HrNIpvCrq8874bMnEMyI=;
 b=KHWlSSlCHYYvm/7uf8Bq/Nh/1D5YUFY43SxiQHTrM+CZgBBEUvzUwnubOIjTPObo85vx3isl9
 phOXfwAqWyMAEGR1hXncNc45Vg6o/MmledZvyzTaKh9dJ+d/juXhCIu
X-Developer-Key: i=lightofmysoul@gmail.com; a=ed25519;
 pk=jeRUlfmkhE53CJPoeIIXgu7rTE0ybDRH0HQrEwbydzg=

Document the Temperature Sensor (TSENS) on the Qualcomm Halliday SoC.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
---
 Documentation/devicetree/bindings/thermal/qcom-tsens.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/thermal/qcom-tsens.yaml b/Documentation/devicetree/bindings/thermal/qcom-tsens.yaml
index c78074fbcecf..3b440f395fe8 100644
--- a/Documentation/devicetree/bindings/thermal/qcom-tsens.yaml
+++ b/Documentation/devicetree/bindings/thermal/qcom-tsens.yaml
@@ -57,6 +57,7 @@ properties:
           - enum:
               - qcom,eliza-tsens
               - qcom,glymur-tsens
+              - qcom,halliday-tsens
               - qcom,hawi-tsens
               - qcom,kaanapali-tsens
               - qcom,maili-tsens

-- 
2.55.0

