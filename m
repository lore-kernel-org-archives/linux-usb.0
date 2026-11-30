Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796046399;
	b=XE/pcqJi4yJxA2MGc3a/s/TSCVh/bc5DwvXlfmbJ4NYnvd+7wdDiDOHL7Y6wofstIWJs
	 rNXXcDKg8eAKhcCK/Df2/tbM05UbFq0wmK5hSGLL871DaCopu5nJ+U6uLUxr5P2FhVJIM
	 +qYqM1ia5hXBEDrTqBuDHFEYRxbVA3unLq7NJXTo8exhSaRoKW7flo8YfH3aJSdzmMflv
	 sk8MSfWD8zuQd6hAZfg2UBI0sCCCqc7otsuQdBa5Rd+0idjH66OUyR3bBF8MayL3OsJlv
	 3LEt974VdrJHnhl6twGvCAY4BJnZcm32D25Gj+A1UL2tAZBb6tR76aVUQGEggZ1I+tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796046399;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=TFgqKxlazYIiygHGpDBq+o3O+fyKWKSRL7cBtsKpS80=;
	b=WEuOlrJwNfY7tNTIM9e5mniyd/1mgQVFffSqTCNRQ3zYcx0eOrJ7LpvekfZHiyv7qzCd
	 5UkMM7maKbGMSomgifWZxpf/iE2+2otoGXKyj/lee305hLu9uXT0augApgoSD0lFS49Gq
	 7KAQsBrD2Icd3I4nbfVHJgtK4hUjNjtjncgyYZU+nuJXMU0aX4QHk0PYACcRVWopHHDd6
	 1can88qrXTysJWC+YKKwQsbM2B5hc09Xznzf8QNZwiOAhFwpu3ooEQOpEwQ/jVCMM6CE5
	 XxyysCsPVcCEz7xTU9BVIxneFwcGkT6bZ7I3o43pgiI/gzZui+TFKMrtRlH1U0q1kkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=na2HDCPm;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58BCC606A682
	for <linux-usb@vger.kernel.org>; Mon, 30 Nov 2026 13:46:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58BCC606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=na2HDCPm
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4a3e706b5dfso6681807f8f.2
        for <linux-usb@vger.kernel.org>; Mon, 30 Nov 2026 05:46:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796046397; x=1796651197; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TFgqKxlazYIiygHGpDBq+o3O+fyKWKSRL7cBtsKpS80=;
        b=na2HDCPm8Z/WQgyR0fQKTy5GIMbOiDEkmfddaXAEw2letzklHGNEoWKiBk62rrPdzx
         fSuFR+okJfZxjdbBjUXriLisOTH7eTcyI5I8sFORIU+p/J1giwP0F7qsClo8Xxw9No7Z
         1xdnRMAQ9Ebjzrhb8MK/vkNMlSv2nBny6Ha6N+nhEFImvDJxK9pbSHwumjEnNGVCB7ig
         TWoLDgnJ0rL0/zcYvXexGpfkZfSuWIr9RR+Dn2uf/iNCvJH6uAXML1VhmU61wH6ZwBDP
         TDVLwiGJcGUJlSfWVrMwI7WLEXBVgIIIq8FOfqmidQZcSvi7yDU7rkE367gznvAsry+D
         oWoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796046397; x=1796651197;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TFgqKxlazYIiygHGpDBq+o3O+fyKWKSRL7cBtsKpS80=;
        b=MJcF2fta0Y4Ev+ydnFbih9YAxhrv5AE8kVt3zMVXQKu/u5V9q2t/asQftfdk6dDLej
         entkwrpeT7c2V56iCDvSUgrLs7RqOuDImJ1GoWFLDNm/2do1/8kxzqqoOimX4GJLfKFr
         Qa1Varosl8wsV8vC2g1/aqOqiyysHDyBgWYmqVtVEKSkUtrTnEvUAHEA9aQsVG0fzfbs
         FNlQJzPzM6pOaS0qUUGPmivYWYVRLQR77JsyFIisGOcH+2jVRHaDC/hAzigV40dEtFGL
         uphgCtNxzeLrSk5dEyrYATJdx064X0CEGCi/G4JZPJrwvU+GEJdfxLFiY6y6WeNDGwju
         VcSA==
X-Forwarded-Encrypted: i=1; AL+hErFUBHFgDR5clFhOvyi10BIbQYleM+qoossoclxDp0fWZckWgPvkohKfMkvwysSGwlsySWD8luK6Eyc=@vger.kernel.org
X-Gm-Message-State: APuU4Z8hK6nWA65Kb3Km43wr9a69ESwKCf28+qg5zfN6ZDyI2PDG89fG
	QJv345g9zEo7fSCm0xlvRHFyJLhDew137eaYjIYP7WA4XqAVyxuZNhIFp6kCeweLOMw=
X-Gm-Gg: AZFdTZewk6SLrcPTxcQopQd2PlYbqhy5z2kLI9fvsj8fohrLSynDAgPFcpvmJ/Sa/zu
	T26vX2vJ8NAHRRrNKKCpnwzviqr5xPk180BMDbsoEzJ43CnmmwIT/fAjhKmGPVoqO/RmpeVCR5T
	SjHVB2f3I6eJkfRhakTVXfA14Yx97CQVe7eUuFuZONVlG8CFEbA42d9od/x/qW/V/e8BiiXA4XN
	i308hJfLxcdwYtRQO1GFS7JVCGBKhGaog744m1ubiUM9av+BZ39vCLylvlEywRsgFlRH1lweftx
	nwwctDRj7SJJQC1695CY7d7zgT+d2OMl4f4mDYKpy0D+PzP4M1CJjI3GDoAiJRnQJBeWN3AziLb
	Pt1IVotiND5AFtv0tb1FaJqdARwwd2xp74lz3wdqjAExuxaXhqgPQf2Y+sOS2q1wZlDpqdZYRNd
	Ul1M/53q5YG6LbOGFdtXop09c5BlcqwznPNEslxXgBtirx6xe1FEqhs9wicNkF2zbYi8ELo+e+5
	H7MethbJrDkdOKvIMHUzV4AHPx/1UdkkQ+Ed85XLMm71HLjUFA9amxCu7RQGJlcXkVUkBW0lpAW
	7TeeNZbatLXcseHte3FQYdsSu6J7fUylNh7aqg==
X-Received: by 2002:a05:6000:4541:b0:4aa:d196:f329 with SMTP id ffacd0b85a97d-4abb4c7afc6mr44969395f8f.27.1796046396728;
        Mon, 30 Nov 2026 05:46:36 -0800 (PST)
Received: from [10.32.31.199] ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab9cf005f2sm54102610f8f.45.2026.11.30.05.46.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 05:46:36 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Date: Mon, 30 Nov 2026 13:46:17 +0000
Subject: [PATCH v4 03/12] dt-bindings: usb: qcom,snps-dwc3: Add Halliday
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
Message-Id: <20261130-halliday-dts-v4-3-8bd36ef89b74@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796046378; l=1362;
 i=lightofmysoul@gmail.com; s=20261108; h=from:subject:message-id;
 bh=rZ5xhc0Wj0SK9I/jsxkVVRd7EbEiuk5dcQZat95a7Og=;
 b=63RGW54oqAghAAcp++wpsuBx7AaMm2YFPKPJTtHulb1XqrYelvCChi0GVkk63ze1jj7up8xh8
 1TDb0wZAjkPCqLmF1W/5bM7WLbGBFdSDTZu41nxtM/+MpyGcvWqoVlS
X-Developer-Key: i=lightofmysoul@gmail.com; a=ed25519;
 pk=jeRUlfmkhE53CJPoeIIXgu7rTE0ybDRH0HQrEwbydzg=

Document the DWC3 USB controller on the Qualcomm Halliday SoC.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
---
 Documentation/devicetree/bindings/usb/qcom,snps-dwc3.yaml | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/Documentation/devicetree/bindings/usb/qcom,snps-dwc3.yaml b/Documentation/devicetree/bindings/usb/qcom,snps-dwc3.yaml
index b77c02c64d45..7a8b72d2929d 100644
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
@@ -209,6 +210,7 @@ allOf:
         compatible:
           contains:
             enum:
+              - qcom,halliday-dwc3
               - qcom,hawi-dwc3
               - qcom,ipq5210-dwc3
               - qcom,ipq5424-dwc3
@@ -570,6 +572,7 @@ allOf:
           contains:
             enum:
               - qcom,eliza-dwc3
+              - qcom,halliday-dwc3
               - qcom,hawi-dwc3
               - qcom,ipq4019-dwc3
               - qcom,ipq8064-dwc3

-- 
2.55.0

