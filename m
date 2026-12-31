Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798730440;
	b=tkLke1Lk9Cw6vJtRa++uj/JJaaT9McUDaINuAc7qAu1hWy+vS/ESN0elsmThNF/8kGfZ
	 B7VKhnGE/Bb6Wf+ek3Q8/52Ccg2f0JkQUjvZrq5wNvgS21a5uxo759lRZmE4ZDwel/g+e
	 xNtku05hJjPoUL6FyEQifyw8b2s2OBjm67fG7gT/cQuCzObGqCnEdNtcDFNdgRgQksMaN
	 LG8ozExgxfmx1V1UqiBsmhe+6rEu5ezBElsCzz+DukL9XnYLI2GILQlbVrAwkMYgVQAwI
	 ggU9KH4EbgdKBAO/DnkvacZwynQ/PsMRMaDwQxxPSQ7xvQyZIPnLfVvYPri0OyD/kCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798730440;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=6gvtt1Or2hVWVXiXqPGoS1ErataHQH9ZQIbTy2LEfzU=;
	b=zvxsWCcViE0KeiKEq+hu1FNfdW+KitP+7M+v2F6zwL6EKxV5bmj0AIMU9f9+ubLzgyRb
	 NtSO9MJ6nN1C6d7dCIyZI+B87Y8y2ihMtSsoFHtW31RibYtzk3DDVag9u+DXRzAmLxs2C
	 FKO/NY3mvmBRVOTXPHeORMAaLOxI9ErgBVBPOHLXIyx8Qgqs3Drtajx+QGeNx147Fj1cO
	 9CXCRs/vLz/dZ/bdlxjvPa1Ofo0h18Hha8iIkmsP5uRr8LaPiUPBuJscbBeTsINfzN/g7
	 Rx4Lvkf9oH5LT/L98TSf4lglhUAuK33Ij/Mbpx53C0TlL4rtO9OBSKufdgybkMnvWWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=n3pgh4aQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PREPUP7k;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 394B2606A68F
	for <linux-usb@vger.kernel.org>; Thu, 31 Dec 2026 15:20:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 394B2606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=n3pgh4aQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PREPUP7k
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BVCfqSm3021288
	for <linux-usb@vger.kernel.org>; Thu, 31 Dec 2026 15:20:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	6gvtt1Or2hVWVXiXqPGoS1ErataHQH9ZQIbTy2LEfzU=; b=n3pgh4aQbw0ZvqtV
	peDGPN2OsAktqinsMZ5bHurI2KuRMnEV0OTQkF9ySeChz0y/Gp8sYa0wpytooIYK
	NhW11aRDQ7zBhVUnwv794tMbnAr7kr3opmxfoiZcfmsy73sN21wETY8oiVevFHMF
	dQTJ0Q3uJ5caAe4Lrh8S0SweNsqc5M82y7sB39Ffgk0xpA2D1hRwzFIzo7cnatgX
	4cV+OzzM+mEvWbdakBXon7VGc0+CsmdXB+3mxruE4GGkjtbr0J2vqZf0BBZdWULU
	8APIuPqphgnsI59BECvYUZ4ZWBx76ic7HMMy0tTO48/wAKuyKREhmG0gldjuNMCd
	iE8s9Q==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jwcjqstg2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Thu, 31 Dec 2026 15:20:39 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-95446817e16so1445206985a.0
        for <linux-usb@vger.kernel.org>; Thu, 31 Dec 2026 07:20:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798730438; x=1799335238; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6gvtt1Or2hVWVXiXqPGoS1ErataHQH9ZQIbTy2LEfzU=;
        b=PREPUP7k2jvkqehjI3s/DYw7XBVin7ej/KuYQ4yqw/W9LfYivmXPZx4AkiN8ntaOT6
         3TQEfc/oj7Ih4mEPSigkA+3LqQgz3mKTWA7GAvqsDPNm3fQvsNw34mW/IDaN+cT2BGJz
         AokT1rqm4Ll/mMEw/Y85XHpeFaRgnmYXlCl9/nHT/eqEQwvxSNY1jtTP8XmDWamS3/Hw
         deifuEsxgpSIhXxNTkmqvCFQkbyrgcCWOjg7qIn+YHuiCoDTkgkE1Irz4djtIkUvYhdY
         +kWFmE069NVVesMFAYdocKJFPiRgbgVz+FTHAFrKmaGuhCQCZsGICh0BjHIPUL0gz5Wc
         0JLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798730438; x=1799335238;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6gvtt1Or2hVWVXiXqPGoS1ErataHQH9ZQIbTy2LEfzU=;
        b=ISdlzF9CmIjnmGg20cJ9CFIJ71BDeJwGc2KOSynG5KEZPcHv1RMcYop1FWEYWpDxAr
         n2AW4ErFSqWKW5+cHaYDQ8Fh4vw+9gJhClL3I5zPIuFeuC6cSsANpvYDGpWp8oQXGWP+
         BUHbhNr1GPxgw/lvUgNFAsUyF8O3UUt5Fa+fz4A7CUT2u8C05Vqa8HE0n70h/1HdERsB
         RhtRILcF9jpvX15c6KrQsCzpY3PPhtDYQfDAUfLbyiewnuL6m+5Q/bWQJ3F/qbwmEph1
         06VCxkrRrd1mlWxiaOdfzuqcR82BN9tS5+Qs+f6ALEniLOZAuR0GBbnVTHhLXlFevPNO
         L73A==
X-Forwarded-Encrypted: i=1; AL+hErFZRwLxpaLzsgKbp36c2xskrQ3P7ZrcUUQ2rnwPTokO9iD2IUpAyYWW5zdcIcrxMJVRG5ELbVJLOH8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEJfxZth06tIIPuQlEdrJtojg71mUHbkChQ19lmwG8l9ZIXEKsw
	RD7pR3NEmB9WJ+HGXTh1Jqokqb5PKYjlc3pJl1UIedRhxOeTsnWIeqR2ERdXJ/3fMFS4qjHAD74
	fDsqFfYOnr6VwbGrCf5zl14IKCAjz6DV+yHZ8rT9G3kTxlQvXBqhFiRguSrW8Q/Q=
X-Gm-Gg: AZFdTZc4nBL5eyo/Y/BaB+ZLoozPUERb37b81EXgwPlYX3JNM3ou9EKy2leaHBH1k7C
	nXjnr5pYUTHlz3HnoK91wZbUIjkaztf7ZPd4pt6k1D6gyV90EUUwM8jVB4cjVOTWdrQeGVM94YA
	m9wdFJzEBnL2IUeYuE9IMkQnPyH/P4gljjmnEi3AVo7bf1Y9KRkUdmb9IBS/fzids1FuC2F3UbQ
	B9oYe2dmBIo478nKoV4A+wwwdyuNybkGT0Rid3ZR4IFV6kK7eEeL5S8ZKoyWPxp30AJtLSrIpln
	koHsWYv6ebddqjbeyJLd9QTY3zCwshxGbVgQi5Gw8gG6GA/7qgiRu3bS9c+58VU8vY+a1V6BDs4
	ogPkumDTzfEXD3S+bboGy+mBz4+etJC4xmSCr3ciZ7wd5arMFX2YkexCd/MLKjfsi9L4ME4j6P/
	I+0iLjHJSKKgzdb3yA3Icx2xUAb9IbSODC4Sw1m7gt0I3z+LLnDSv6Itcv/4iGglc9CovCu/9p
X-Received: by 2002:a05:620a:4409:b0:94e:49e3:6df5 with SMTP id af79cd13be357-9562c5d0e91mr5046721685a.67.1798730437751;
        Thu, 31 Dec 2026 07:20:37 -0800 (PST)
X-Received: by 2002:a05:620a:4409:b0:94e:49e3:6df5 with SMTP id af79cd13be357-9562c5d0e91mr5046716285a.67.1798730437172;
        Thu, 31 Dec 2026 07:20:37 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3cb86e62c4fsm22841631fa.36.2026.12.31.07.20.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 07:20:35 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 17:20:15 +0200
Subject: [PATCH v3 2/7] dt-bindings: clock: qcom,gcc-msm8974: allow a power
 domain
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
Message-Id: <20261231-msm8974-usb-hsic-v3-2-d48dbdedb45d@oss.qualcomm.com>
References: <20261231-msm8974-usb-hsic-v3-0-d48dbdedb45d@oss.qualcomm.com>
In-Reply-To: <20261231-msm8974-usb-hsic-v3-0-d48dbdedb45d@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-gpio@vger.kernel.org, devicetree@vger.kernel.org,
        linux-clk@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-usb@vger.kernel.org, Peter Chen <peter.chen@kernel.org>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1172;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=ZHwuoCpoiNuKu00kQDGcJkJEeLjfionfVxsBj8CY7U8=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrNnK5JNhk7QsLeKgXoiyiTu/guRhQXNqCbE0Ac
 /qDFK4bHmKJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazZyuQAKCRCLPIo+Aiko
 1b/WB/9pFupD4Ri/1vWh3vJU3Cg7o5pbr+pB+yQTKd/wpvpaQ7hQ/dTYcOhxf5z+U6z8LqneIJF
 B9ZRfeyQy/UtpRApI2fJdQy/7NHfGnecXucV6LeTs71JpZxHLULfFqwIRGLi7AS5gAgE8twQ3Rb
 ytvPX1bw4ZCeXY7h+RBWFwTbr3y4PnkzRzlLdQ/bEmhOrpFZNxL0PLWyROVVwic5l76zWFutvUm
 SKG4UHlRf65LVu26KjfqCGxtbIc2l+ffs7YN2Qe+HQpj4fPHosZ8ayFYK+03DoHZfpGNepvl4va
 3N+ZTiDnSXem0pWgK5xN0flj4ltiJZ/xkKNvQJ7/TxXGFoUk
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: NsoVxu8nhgoMtPGXtW4ZaTggpU7QKYJP
X-Proofpoint-ORIG-GUID: NsoVxu8nhgoMtPGXtW4ZaTggpU7QKYJP
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDA2MCBTYWx0ZWRfX1UKMV/6XpZlo
 EG0TgXFUGy4QoE0ZebZEf1V8ylDg889hR5q47ljjaG+9Rt7z0nLWLjiDSDhXxVMDwzIZJOXb8Qa
 obo5Zq8UtPQApMk0t8poZqpeX165pnw=
X-Authority-Analysis: v=2.4 cv=QanzLcbv c=1 sm=1 tr=0 ts=6b3672c7 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=N-hMMUalJ19u-V0iceUA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDA2MCBTYWx0ZWRfX9AWWRIAhju1/
 C2UsdG8ItSlPUyEcPqrihA35KfL+YZOhik+J8nOilnZaAhl16U5Yf/p4xygGyIdWz+4/EDzbcdc
 TrV26rb68m5mKNbKZTFjUnx5n3SWG29pE44vv1IXmJ6SoJNTkYDykVR9+nJZdAC2AsfSKFyUEBz
 jrh+oQj6sSgFma1sWB9c1mWgZrEM3IaY7k7T0L5byUVoAoJxP6EepTqJ7QbBSMsKJ+9kho8ONMN
 GvOfioIiQvsbsgAT6cqazVfB7iAMowx4Mk2errrRWSA8q4jk3tdN6/JrTV0615cwKoDYBc02R33
 rbpyZpSPgvHefSmz8YHgL6gI3LGtwitQ7MfEGQ3OF4TEI17md6FVLW5GGUvnSu0pQGyv71IVWy+
 VD5iqW4gjKlvLq2e01IqG5mSFE3Fqj8WKJvO6tizgYnTKC/SoAowO6uAF09xZUD6kWawvb13aCP
 DuH54uDL79IGpgbUMGw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_04,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 malwarescore=0 lowpriorityscore=0 impostorscore=0 suspectscore=0
 bulkscore=0 adultscore=0 clxscore=1015 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612310060

The GDSCs of this clock controller sit in the VDDCX power domain:
consumers of the GDSCs express corner requirements (the HSIC USB
controller requires nominal or above) that must be translated into
CX votes. Allow describing the CX power domain on the clock
controller so the GDSCs become its subdomains.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/clock/qcom,gcc-msm8974.yaml | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/Documentation/devicetree/bindings/clock/qcom,gcc-msm8974.yaml b/Documentation/devicetree/bindings/clock/qcom,gcc-msm8974.yaml
index 378dfe7854ac..7a305c6298ac 100644
--- a/Documentation/devicetree/bindings/clock/qcom,gcc-msm8974.yaml
+++ b/Documentation/devicetree/bindings/clock/qcom,gcc-msm8974.yaml
@@ -39,6 +39,11 @@ properties:
       - const: xo
       - const: sleep_clk
 
+  power-domains:
+    maxItems: 1
+    description:
+      The CX power domain the GDSCs of this clock controller depend on.
+
 required:
   - compatible
   - '#power-domain-cells'

-- 
2.47.3

