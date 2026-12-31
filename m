Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798728847;
	b=rcKIKQRUSE4QqKC9idDiKyKpbnokLlTTKasjq3hm6/hP2dHWWuTMLuEm6wbNhW6arSNn
	 9r9fj+pqE9zeuMyz3su/77eBbphR+5avv3xDEHIFvcVIyqWJrsDwbpliKCoYzRX/WHN//
	 eNkoIANS+LRRbFoQHTaAELvu8J7/fdrc7i7ZKpgFCE8O7qZmgRsL/5Ok4Vp2smUyvN3Dm
	 K3rNoVoxa6ebo7YOXU+0DaB8qIVS50jiWqbCT5Ag0j/k5FyobS4zpn4+7/TGVKOB+Wz0a
	 Kc+SJine2tAGgkc9HQa/LCZz4RcHp+5jv90TYyvvfPbiqgbDG2i/RcB+N5cvdj5HimQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798728847;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=/6rKwFEVRrwLnR2ceBFo9BpraHRKwzysOg0BYpqHs7w=;
	b=W9JhQBK0PxXMAMyvd00BL+dpOzTeoXEWc3W72T6AUfYUN2QVoehzEx9vU5K8Zlo7lvip
	 GfMBLsdUPIwoUJXzjPXBPTo2r9enDfLx3SJmHOVzO47N0WbYX72ug5MsuAxYre+sIG298
	 oCSEa3nIU06C9epxwTL5WW7cNvNLedEY8MKUwgPOtA/MBt9wsj9PvM5kgbRotBUrwBOb4
	 x7wkTyVRBes/bUx3Y1II1/O8va8nuPyXuKWspTSGcOfsMNC9Tw5kwnBv5G3BVbzZohESm
	 SPubtKba0gd1ny/c6oPMPVgVksGfBmfA0hTmTlNVj4q45QIu8/dWDUpRnv3yZhAoONw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=h15hi4cZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MHgawzLM;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F839606A68F
	for <linux-usb@vger.kernel.org>; Thu, 31 Dec 2026 14:54:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F839606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=h15hi4cZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MHgawzLM
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BVCfmJg1994487
	for <linux-usb@vger.kernel.org>; Thu, 31 Dec 2026 14:54:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/6rKwFEVRrwLnR2ceBFo9BpraHRKwzysOg0BYpqHs7w=; b=h15hi4cZ+PplDETp
	FUgCh5Pi9sYBd4JK8kKdhzXNSZ0B2LmWMm0Rmr9FakU/yCjJikX9h0CDsBeVbjT5
	Qb57B+zcchbd039tnRfY6nr15NN53QKBX05MSPTIlaQMYwrWWdF2AUGtT2qGrHRQ
	z5KISJKWIlY2Oz6gPn61Ygpd8LwLuRddNV64Zyk1UdZpIhoRD/6c5ZM+zQt6/rAV
	FaRBB4pLjCmBxNl5nCaiOMpL4ca+QFOTMkyKp1TSiCktzC7x/2UZ5YriPoa95053
	JgNS2Uf3csw0dFTICIRlQ7QzO/SLPpK6uhiN/rPmi5b1EvgyqsAPzObycFhR+4D0
	N6mFuQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jw3m3b4hj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Thu, 31 Dec 2026 14:54:05 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9534bc86563so1069621685a.1
        for <linux-usb@vger.kernel.org>; Thu, 31 Dec 2026 06:54:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798728845; x=1799333645; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/6rKwFEVRrwLnR2ceBFo9BpraHRKwzysOg0BYpqHs7w=;
        b=MHgawzLMSRrZZ5ItPjc4jrTbdBHCeQ3bED3T8kmOn9HLGXR0/yFp5FsHzAbfEyLWTe
         ZhhkDRCFMHSGqVLa5IM/rjdeBcLOuc2Obije3tGFMymDk2zHa69ooBAlZJtEvE9JvZTN
         BnnP9FsQweqA7/uUySiYXb5uDcYap/KZFAwQCt0sVx/7B81Sm8ot3XBSwBSQXFjR1uE2
         NAIqj4VQMRfek5EhN/q1gO5BNqHcRrwc9APiy6SWEPXBIgXg4vUiuuqMkDAcxJ8CDnkO
         UP4rIF2ES/J+U+2ziI5bEkjqYT2dEJ7HdLNcXSLiwzEIpsHFicDljmsqUfzYfwpHbLO3
         1vwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798728845; x=1799333645;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/6rKwFEVRrwLnR2ceBFo9BpraHRKwzysOg0BYpqHs7w=;
        b=aiFh3zwdH5RXiWAvWyMLNRX2UV+Hfd+aRwZkP9+Ke71aBkKss6C+F5X9lT+9ijwB4w
         m65mLaXSImyQ6O7+eCCzp0tlRBxWec3A2d27CNxbMoJyEt8bWFVY8UaxYdIiF91aUFzw
         zym5gHQgem87FGIhrUR/IAtFkPUo4ZmJ/+cNXj5s9TI81MWRUYnesDdC7ikBU9W+fr6f
         pTrF33H6/d1XLuYUdEC1kDopRA/7LFfdSCorD2ZROZRX5W3d1TWzCUL628/Ix1WDcX5E
         /UxalhTa4kEzB79x+qnMCwNeppY0sMKsDbwSodPEd2LhjKeY1t2HEi00IVqhBCFJSVls
         uo2w==
X-Gm-Message-State: AB4q+uHYD6p8VevN+DKFEKaOaVt0q9tCI5m+vvU3vsyCyB1hjmVSIQyU
	xf1DMU14so5ev6SJKuRD35tgVBl/NRoLKy9KsOGw7hZVReHbQfvWrRQerqN0kG5dxE7TqHazHJp
	e+g8t5qkJekvbJBk2ZNEbRlXICZZ0O1gHKAVNcyyR0T0UF6x8kXaUtpLsivlDYuE=
X-Gm-Gg: AZFdTZcdof/gYhiuxTKBTHUZ76evlniMk1zmnYoF8pRXuIF9PQMg8y/corEyDuXb3mb
	wl+eme1G00ZBo3dxMwpVA+9YLp5XobtmlcttnkFGjzRl5/k0G4LwUIYNzNflHdYY4fjw74iTtWD
	AxqD/jLh7hIkhVVeYvahKCqFBu9LIekfQgvjbhkr3wRhgT7B9CjG0oAIk4uNbiuc4fQf8Eqh0q7
	g2Qa2Lm4YgEtxo+gTarp9AiUPSdX6IARUgjg8MIZYANmFJeV5Y4pYXU/nDqwNlSV9clWOJsZjst
	Fd6YS2YpHs2LT5QCOWi8tMoRLqV4w2qMNYoI6JGXJY+CMgM68uPh0NJair/NE2Khg+8zKVnyDA/
	qKxK/XDXF0B0l7eex3HTrFX2Bk7mFsGld/ypyOav//hlBRi93hMv4UyJ09LYt+R8OtnIFTIcdjI
	Lp2BMll2aVVvyS+7bEd+D85iDDikezhyHLMYm19vngKPasqx7gw5JhajYFoRVMbiYi7GEqTkzu
X-Received: by 2002:a05:620a:4622:b0:954:5c6e:c555 with SMTP id af79cd13be357-9562c9bc282mr5637521085a.49.1798728844717;
        Thu, 31 Dec 2026 06:54:04 -0800 (PST)
X-Received: by 2002:a05:620a:4622:b0:954:5c6e:c555 with SMTP id af79cd13be357-9562c9bc282mr5637517085a.49.1798728844271;
        Thu, 31 Dec 2026 06:54:04 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c42e1ac8e1sm58426571fa.26.2026.12.31.06.54.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 06:54:03 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 16:53:51 +0200
Subject: [PATCH v3 1/4] dt-bindings: usb: ci-hdrc-usb2: allow the HSIC PHY
 as the ULPI child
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
Message-Id: <20261231-msm8974-hsic-chipidea-v3-1-dcf4819fa96f@oss.qualcomm.com>
References: <20261231-msm8974-hsic-chipidea-v3-0-dcf4819fa96f@oss.qualcomm.com>
In-Reply-To: <20261231-msm8974-hsic-chipidea-v3-0-dcf4819fa96f@oss.qualcomm.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Xu Yang <xu.yang_2@nxp.com>,
        Peng Fan <peng.fan@nxp.com>, Peter Chen <peter.chen@kernel.org>
Cc: linux-usb@vger.kernel.org, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1374;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=xeh7kvD92abomWgJN2AlWJfxHmc7n9JDbaL1aA4HrxE=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrNmyFEVdJTfioNKqWtyScQoEE1wX6GnX8XU5ld
 vT5QZRDad2JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazZshQAKCRCLPIo+Aiko
 1T5fB/9WT5PSKJnhN4ed1F4MznK4oiNes01XeqPnEB3jl8OtCubronj8Pw/b7JpXbUaIM27JBp2
 WkJCTzaG0cMC7rcTuY5VbPj/hzxJzCKFFwSmVdTsvlVzAVBzohapB/fEtqAGiEJC1SPx0eQJeEr
 pflcL22OiedeX4Z7pBUc8xN9iKdOW3X07qxqForCNeIqNAE04UwDqzDTO/D2vqsaKZx6FmZnNhT
 Qx94hiF2GVTd+6otFYGzltUfUhv57tgC9ZRoPEtb7aF/K+FvMTJmaPGpdoZ/Vgbyil7nvLdiGbA
 TKJFu7iCmqljo/pAxjxp6CjdXMAChVnpDeGPa27F6Ti0+pJs
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=KLTPn1Fo c=1 sm=1 tr=0 ts=6b366c8d cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=PYw3GZkS7KwsNStVb70A:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDA1OSBTYWx0ZWRfXwbAhc7/UmAOr
 Q+FLSrs/KveUuZMUju7qx4LxPjeCOhO3RJtZShddcBY/XVt7UZ4KpoJtlz1sfjpKJGQEZk3EwHy
 SN/NtBLoyxfSnMKYJufANYJ1uJqdD/E=
X-Proofpoint-ORIG-GUID: VrZTJprk3hPdDs0Wv9ZpHpuwNmVlE3YO
X-Proofpoint-GUID: VrZTJprk3hPdDs0Wv9ZpHpuwNmVlE3YO
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDA1OSBTYWx0ZWRfXyyY7ajSbt+s0
 vyD4nuBFlCZbanbEi4z6LD6Lg9J6d8FWyU746MvQpy0z2nyDf0pbvXGhC6bhN3vXJ+hcu+IdxmF
 CXGt2FS/MaAL5C7z6yfJmxq/hVaZbNRslzO7ixDRv/95dg5GoZjSICCjAuvoIPk5YGPVKX6yLa9
 RgIkNj7IdjUcd0SFug6RAGh7nNEngPWwRRvjeJTtRpCbP95BIDWI6Aj2emGXeD6NZNta7VAAiW+
 /VzPdF71O/xmObw+pbqeHBw1fLD2kEWDwovW5EiFoioxt106nlY5znbIsIvWbZPp3uBaR3n0j7w
 mggMzo5owH0iSggmr5QeM4xl8xawCPimxsZcZ5/WPMVTiAHjeEHQpATRkG+479Bavg2znOmiqs0
 rN2/z3YhyU3zLya6XUF693A9uIRF79hgAp78JP4YxstxnAsZ+oFlhtRkAHVCDw9LedyDGsdAArK
 am6vPtNuhMe1WUf8sRQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_04,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 bulkscore=0
 suspectscore=0 adultscore=0 phishscore=0 spamscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612310059

The Qualcomm HSIC USB PHY (qcom,usb-hsic-phy.yaml) is a ULPI device: its
driver is a ulpi_driver, so the PHY node must be a child of the chipidea
controller's ulpi node. The ci-hdrc-usb2 schema however hard-codes the
ULPI phy child to the qcom,usb-hs-phy.yaml schema, so any HSIC
controller instance fails validation with bogus clock/reset/compatible
errors.

Allow the ULPI phy child node to match either the HS PHY or the HSIC
PHY schema.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/usb/ci-hdrc-usb2.yaml | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/usb/ci-hdrc-usb2.yaml b/Documentation/devicetree/bindings/usb/ci-hdrc-usb2.yaml
index 18f828e4d6df..54c8fd070b12 100644
--- a/Documentation/devicetree/bindings/usb/ci-hdrc-usb2.yaml
+++ b/Documentation/devicetree/bindings/usb/ci-hdrc-usb2.yaml
@@ -83,7 +83,9 @@ properties:
       "^phy(-[0-9])?$":
         description: The phy child node for Qcom chips.
         type: object
-        $ref: /schemas/phy/qcom,usb-hs-phy.yaml
+        oneOf:
+          - $ref: /schemas/phy/qcom,usb-hs-phy.yaml
+          - $ref: /schemas/phy/qcom,usb-hsic-phy.yaml
 
 required:
   - compatible

-- 
2.47.3

