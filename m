Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797360318;
	b=trFsEWG2VY1h0EakGwt2QjQyxARy/A6ZwYF2vOee+MTnEM22Xk5m/naly46+4bhAXwhb
	 fHiyUKZP9JxRtV6CPQydXvuBlR1yxU71XAdCoasNOHFALlFd3usJiZvS77hecLbxeJ4lR
	 s4CB480zhq0DBlHpZr38LVBPBXCFZx9wx9dqLipplpVlf1kDBSzjdVUvtpyjW2mWIYywo
	 6eBSb3KbckhFxeFeXYU9KkhQvIODJLfq0SW5HY8Y6Gn7USvr/7GRPKJ4mWxvgWVBuwsyR
	 qyyLYOsByt9GJYCfw5rV+rAutdD0jGj63/ZOQWOYVJCIuPV3zqtUTmpa0rAUn8jvswA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797360318;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=/6rKwFEVRrwLnR2ceBFo9BpraHRKwzysOg0BYpqHs7w=;
	b=vu5A79r70+DBhRQIg+weDY5QCeZjp7x4Hj9XNqRfRMobq18rZHoRsNKdmS0jBW/MP+dO
	 uCwN4mov7J8zqbT+Ys6jEoRMWyt6EmdweO2BjQlgMMpaB10GwYujbPouyZM7U11zu3kmC
	 TYyOVzcSMwrRKQvmE7nDXEc04yO/RHFo6fd9hQQ72mnYrfW5dj9j1Xq5SGsOtchhd8Nyn
	 CJWSATgySqEvYff53WTw6+sBl4KbF5KYmJPpjIHSErFt5pINYCcTtPtX7/s0JEIjYnAIX
	 SEZYXG1VZ9s0LCiikNedlJ+Jkyv5cOKOv5UOCMz0EF7690lObPuFSSde7GED37lBR8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Jt7GyROe;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X7GzbOUw;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0137606A33B
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 18:45:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0137606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Jt7GyROe;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X7GzbOUw
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFGwhbL2589929
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 18:45:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/6rKwFEVRrwLnR2ceBFo9BpraHRKwzysOg0BYpqHs7w=; b=Jt7GyROe5LRT9ny7
	Su6VltpEHfyEIJRm54DENZxL7q6ZvP9+XBwuMreaNKkQlkPiHBMrg/AitqPkFtyZ
	Aw+XHOCoPFDXj1r8y+Y0zL7ELx/1INMRugjvYXzplNwtv1vnk0ckhrICTcN+0zAi
	u0FhXWqLjmulypQsSRylFJJSI3KbY/yBpntRhfbLorLqNcCulyongaZdlukdYdp+
	ToEi/LF+Mo7DwZQn6FM1Y21LNHsLnSrqFt90aYpVvgvVQUMLGcdZV7sD5n6GQmu6
	4KB9nNHdfoo0eMkb+h+sSkdoh9DywvmWHCGJzE4Z0oXq56YmxzgknGu+2DcHJizb
	13lFMQ==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk6yy95vh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 18:45:16 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-560292e4c75so20294751cf.3
        for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 10:45:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797360316; x=1797965116; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/6rKwFEVRrwLnR2ceBFo9BpraHRKwzysOg0BYpqHs7w=;
        b=X7GzbOUwzFsu6AAiohERec3KivxzkEAIh00Z2X4cf0elUl6lkQmjpvYxlSc3ZO1hy9
         kLGjUd1Nwgh4EjsHHh/4pZ+X+BWUBznUX6G3kyhe+A/Up2/7gYX8H/jlKY046Op7vuyP
         IpcRMNKNplHPIK+vENMZAYws5zsok1tYKzHjxVVP260MRTDeXSWl6AzZkzpNVTi8gWBd
         KYMZNd1jMhFrFNAD8Mbwkoyc16wgmyrYYzDbuOLhMDQTjFuNXwmDkspzoWSsS/oxZ6RW
         TShtDOl5h+xXhInoDyPrO/u+i+RMf0S0feAHdvb1ckppUJ9G+KakDFcEAzO8n0JAX8dK
         HOGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797360316; x=1797965116;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/6rKwFEVRrwLnR2ceBFo9BpraHRKwzysOg0BYpqHs7w=;
        b=11Ey5qcazxpRYN4sxEZ3O0iYCGDd/N11qm9FezSgzL0a0/V6JgBi917zouCier4kyI
         YKfmJ1PHRNoibq6bQpn9NjAopaDy7Y85rCYm9xeglL4ptH5EhLEhT4M3KUWUpWRZRfHs
         UgCSY+ZD8eevsAAaBwFqOEt8/hnDMR78d1zb+QHLcQhcApVCYVy2glUoqMDx8yKfc8ti
         WPLkjxoh8QEDEE9eDJHlMbJbTvEdywOqcwUb8x/w8Ds23OeoC9Wd7JZ3SUP6tB8N7KdD
         Q74Zvvy6ThWPvBp36r8z/E4HKHOYoPJR1Nwww6fCUrSotvouiYMIT48H6P+IG/UWwJ70
         U/dg==
X-Gm-Message-State: AB4q+uEMo7rdGyyq9OWRsStPQx6Fht6CCvWrVFdH/A3Y5ZTFDHj/kpzp
	88g8IIFS83yblFO1D0NyoCQmqJxWUvc4pgTkTriPGE3jehIsr2twTiaGABe8T/8Vke2/c+gCAg2
	6V9z9iO6PB7c9eEHJZhVaPMOqTa2/X4B+WN5enVpo4lhRj/kNgNpcUO5VUL4WxsA=
X-Gm-Gg: AZFdTZeurVK7xv33FQ1wM2gBdEUVm68PJbOyvRYTdCMcYzbBVVqbdhSSpwKQX1+Ch1M
	RX3dpLgeTMf5M4YcIBI7l3lFQfyAnW4xY3dpWUCwyKApMoMwO5uhwHJQ032gJtPqsVmYOeuuqK7
	YCA1qfsjY+bpzJ5rUX1mis+WC7bDyd+K5Vvjdh8I09zvMBDPjcI6PcbHXh7/9qDiRMQVejW0DQ7
	vDFsBlARNbe0nixWtnF/sO4PGz2u857NW/Agl/wknsv+NCoUJV9JN4Og2Ylp0JxFTntaW/wwADH
	E1OuzM1Ly/bo3/c1WMf6+qtcW1Q+e96l3lGekBE/Tn06bJr3dkxRAOZCt97cpO8m8TxWGt4uoCX
	bBaTX8ga2rRawQ6PaEKezec1cWYk0dqL28hVcU99hCTpeNi3BZiq7MghN9uWe9dz3/T1B6w5oBg
	Snhqu1MJt4W5e6PwC7p4NKD0rOEluXKqm+eCsJnAdGwXsknwOspzTpubwtZkHa2tIpEgQPAfF1
X-Received: by 2002:a05:622a:a0b:b0:560:30fa:e400 with SMTP id d75a77b69052e-5603de02cc6mr3721551cf.58.1797360316044;
        Tue, 15 Dec 2026 10:45:16 -0800 (PST)
X-Received: by 2002:a05:622a:a0b:b0:560:30fa:e400 with SMTP id d75a77b69052e-5603de02cc6mr3720951cf.58.1797360315460;
        Tue, 15 Dec 2026 10:45:15 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043d4e3sm654761e87.75.2026.12.15.10.45.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:45:14 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 20:45:04 +0200
Subject: [PATCH v2 1/4] dt-bindings: usb: ci-hdrc-usb2: allow the HSIC PHY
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
Message-Id: <20261215-msm8974-hsic-chipidea-v2-1-0e15b4f3ce6c@oss.qualcomm.com>
References: <20261215-msm8974-hsic-chipidea-v2-0-0e15b4f3ce6c@oss.qualcomm.com>
In-Reply-To: <20261215-msm8974-hsic-chipidea-v2-0-0e15b4f3ce6c@oss.qualcomm.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Xu Yang <xu.yang_2@nxp.com>,
        Peng Fan <peng.fan@nxp.com>, Peter Chen <peter.chen@kernel.org>
Cc: linux-usb@vger.kernel.org, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1374;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=xeh7kvD92abomWgJN2AlWJfxHmc7n9JDbaL1aA4HrxE=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIYq14RBGSftMWRQIVOvqEfUklOEHBxqzzLxZt
 Fy3U2LYHpSJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayGKtQAKCRCLPIo+Aiko
 1XgPB/9T64/CDHiPYdyYLqOmiqBeM1qBMyRqL2kAYxpYznJ242q7G2tzLch6LvOSrHX5yFVxAE0
 QNlvQZ7kKlfXxBx+00aGM+/TTZty0s8KREsCO2JAOEN2LiT5VF6VdrT3aHEZgHpkpCvGuvlQtAQ
 SbQZDUqKDnB09gFbfn+LsoowAFs5wVs3/0JzJx2iuX56gHCVq821IyixFfZ6AxqroYtuYE2CszI
 xGet7N5K2t2ZD66uInBy02a+J+Qi1GqKAHSV8NOI2BgA0A+ya4aJiaBXyKJTAC8v+vE0a70X+gi
 iCF08J/sSw4dyi2M58PanoELTf0I0lERWcq2QK6S7ZSGAwjF
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=JJWuIMKb c=1 sm=1 tr=0 ts=6b218abc cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=PYw3GZkS7KwsNStVb70A:9 a=QEXdDO2ut3YA:10 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-ORIG-GUID: os3ccE5g6QUYFTG32xIa9T8s3vJVz6iL
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA3NCBTYWx0ZWRfX8m8VwE3Br921
 QOoyH7FvYRIVokyWyhQTfhlwtJV1WJSJG90NBwi3yXoQZY81k+3WtKPtj4hC24Sx7I9b0MmMsCH
 1u2ZgqhBuAl2z+HtrXIPSFq9cF8umcvIIIRDI1sLi3RvCdZllLLxdQEfQGe6rVJ8BDJuU+NGAEf
 yG8NTTCjt8NmrV3/AmNJY/Pnl1mc8rS5cScaXK7V/z79+33ZdoZgcxSl3/gBCKVXAs+HEeb/x0K
 3NjwMMlRx3nixfPe/bibNpRVK0CyHfsws7KS6Y+WcQ0qv1Edd7IcsIR2XZmU2orReVmJJmw1xZN
 FyuTJgR++R27tw0o3WkOU+RuhCPEVNIQWEYSueRPEn4+CNcM0pycA4uA5qsuRCAKA9VNhE80Bbk
 QNNLtplk6a9xG1LIKNvq77uiG4grYxq6NnKDlvS414JFm6JoK12LOQLPc3FVf+WAkL1KEJhs499
 iRTynJ6n9fzR9lc48Vw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA3NCBTYWx0ZWRfX5A5Mpf1kZEaw
 nIwbJmJc8GM6jeiG0GFkOoKL2deSDpNNBFjMfCzSQqIcUtJKOea2nr4kVDDuQC0bb6aNoQ7/Tq0
 WtXIq3QxG5ZP6YQq7wsqPFvpWaTI3ok=
X-Proofpoint-GUID: os3ccE5g6QUYFTG32xIa9T8s3vJVz6iL
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 priorityscore=1501 bulkscore=0 clxscore=1015 impostorscore=0
 suspectscore=0 phishscore=0 spamscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150074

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

