Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796826127;
	b=AQMkeYJO9DU/IYUcz+UMq3l78aB7i1dkq/uwgVyREiGfTfy7WrLgVUSEz0r1FMNiNfj+
	 Tq4EcCg+C4fK9FN2LUXbUDsqAgy7n1a5AVDzQx7QbVRNgUjOe5sK0LO0JBcPQ49VSrquE
	 qQn3SLoFdKtjo+svGHFMpkaRYu1R7GM1ZswBmWL/bN2isYIJvIuWKjMBVxU6Yd+dEPsNY
	 SR+FCEkjevnnxspTBSxE649nyCsOaCpKuL0oHDcEBrEA3VylC7jQafs/edU3Ffw8ng8K3
	 FkM+dUk8gA/+u3CCuv8RNJBVVutilz9cFRjNtmRzYhccDAcTBg/ORG1L2Q2NA4NFnyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826127;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=kW6YYG+EM5ahF9/BCfmefFfV2cm++xvxn4PyznfGbZY=;
	b=ajYYZTkCyYcsMXJJfPMXLx8WwggER3hTOTmW/+5ucupaE7XjJqvINoO7X8bHa+aUuLoP
	 RyReLiooV3MyUe/wlazp133NnnW1chav4p7iEuynr27F2rKvWBi9JSfypDxHtjbT+7eb1
	 5YQ82ZPTZZz3rZ3HkIiFEYoJnEYDiDNekxoWiG0F5GcgOEQHkhIyjerEQCYjgxoBdkkbw
	 ZvOr9xE1aRILB03fVmnKQg3CQSfkqhM/9ybsFLMWw3Ntv+mWufdPhKEHM+nYOQUM48ST9
	 0AIeWzCsHyaW1W/7j8ykGe9IFsrMl+DP+e3fcyAzjWka8vXn0ddSol4UrLJ58DGeRqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SFlebRI1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CrmQBLsx;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A14DC606A692
	for <linux-usb@vger.kernel.org>; Wed,  9 Dec 2026 14:22:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A14DC606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SFlebRI1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CrmQBLsx
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9AT8g71101576
	for <linux-usb@vger.kernel.org>; Wed, 9 Dec 2026 14:22:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=kW6YYG+EM5a
	hF9/BCfmefFfV2cm++xvxn4PyznfGbZY=; b=SFlebRI19jyKLc8OHi/iCnJHqok
	EyFqKcw6fUtnQ3P010IyUzAQjLduRWA2CB/1/AB6P8RaUatMQHgQxfj9quAOLGMV
	TrXp0Ig/bt3ao+7SKa5VayASmREI890p1S3Flqwvj4bfjmYatej+DBkcmz12MhDc
	jJGm8gMdLpKfuqvE7mh+eDiDQ96zCQWL3SrwpXaTJyclB4jOs4dNMVchYIklIb1Z
	BDsehCsG3m7/WIGqjrobZY8QwvYRLSOGldSDyAKbdIOsj1+d9/uowoJfD3/tIt92
	VDnGgXy2/53A9m+adixSRDREVebsQtCs6bk3MrHT5oDN3pct2nEYU/A/WXA==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jerh93u1y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Wed, 09 Dec 2026 14:22:05 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f05c68629cso7827415ad.1
        for <linux-usb@vger.kernel.org>; Wed, 09 Dec 2026 06:22:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796826124; x=1797430924; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kW6YYG+EM5ahF9/BCfmefFfV2cm++xvxn4PyznfGbZY=;
        b=CrmQBLsxn3ZhD55eVUX8F+FTwZLpE2xbRUqhpdIZnijCQnp1E4lnZSvr09q67fb4lf
         E6wcjLtYKWHsdTKWCAjGuhDLkNtuWw9IbLNJJCmCZKGs6+rnK8U1/o/8DeJ146wSnkVb
         HZJjx7jBINXoo9zN2neoqLYq7MwToZq0IrnQ/GZ5kHiu4ZAdEkEkpyCRgifmR+ZmlDfg
         VmX14Fql58w8MAd8VWG7l/thktKrz8Wm+njhzfUMEFYiMB/T8tuiNza1ECwJxEyRK9lf
         +udq8I3IHjSMbz8o3OoCMrNKVwLmdfiLNz7T2xVwGn0GsMzxsbPRvLsnO7nVRwyyT/pk
         wkKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796826124; x=1797430924;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kW6YYG+EM5ahF9/BCfmefFfV2cm++xvxn4PyznfGbZY=;
        b=DnzXolNzaJk8ZM7NX9FYta7Q4ia9IbHhaRNW3e3FaaH1qVK89/cqCvqZ3p4JZtbt/2
         R5Teec+TwZKpiRZKZ0tX+pFOLGG5IcEn+wbfl9tUS+wiHWK8FtsyPIv3mVDC4bvW7dAS
         tUiuiCnGChzcZ0H9Yqb8GZaIzSYGo0dHDhpKHAtmFrMzfhVnrlnYrk0YBhu6CVT2TG9W
         ykdZdPOOUcxtOaIfxEBzE6UvQLwTeVpuWBT2JmJAZIXUInntz4EYuvi7zai/8GgA3tM1
         WxFpTieG/adI4htO1oNUO9dcjc/IO/4pTVI9TN/H05AvKkJs1kc7r06rkLOWMPl/YEw2
         xS5A==
X-Gm-Message-State: AB4q+uEmpMHnAj2QmCUfR9ZsOY64YBQglIFYiIywzDsgGrmMYuOnQ0ik
	ov9NLuUy0A36KK7fGfXlwvh4EdHadWuRH85/qsfZdYpbzLH/RWEt1KuiirqwlbyNPheUNvVsgwZ
	qB8R4H9tUMVSC2H/sbB2oKykC/SA+tJXvcJWQzXEg+vFOfyDiDYbGzhu1cQ3d/xc=
X-Gm-Gg: AZFdTZfNdlWEQlzrL/r9vejFsEOwKKWt8ZcscaIPkJ4LGJn+PVDwBebNM0+sMuSOsaE
	qINE4vLjCdn/l5aO9kbUJl/w+fQcAlA+duxZITsBl6C1/YAv2krfaosNUNE75kSaqBKTwrXoxMJ
	PC7MpKIQnJ4QzZ+NW4MKaylkM0w8Op5pl42coMtd6k/7bQXCVZk0Mi237b0EYrmaUw21G87Nj6f
	+mTXH4CfjU0JrRlMyXnjK72aujJsyt5FX9Trax/1zxiNpUnRYYbJ1R2mZuesSdX4vKk+0VWhwJt
	G2K2bWa7R4iqeB5zZw7oBZZH8czddiSeYMWs7cV49T4NW3gTUya0nOKnDu+kWlyyBY0Zt+j0p1o
	wN9YE88pQlLvEiWApl8AOZFzX7bAsL9jas5jxaEQEgBDkrBA3ccjXWJ69Wa3Ygh2q3cw3UQDwDw
	p4w/f9ZA==
X-Received: by 2002:a17:902:ccc7:b0:2ed:29a5:7828 with SMTP id d9443c01a7336-2f42c55ec88mr27014245ad.11.1796826124316;
        Wed, 09 Dec 2026 06:22:04 -0800 (PST)
X-Received: by 2002:a17:902:ccc7:b0:2ed:29a5:7828 with SMTP id d9443c01a7336-2f42c55ec88mr27014005ad.11.1796826123856;
        Wed, 09 Dec 2026 06:22:03 -0800 (PST)
Received: from hu-faisalh-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b587dsm17421915ad.26.2026.12.09.06.21.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:22:03 -0800 (PST)
From: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
To: Thinh.Nguyen@synopsys.com, gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
        krishna.kurapati@oss.qualcomm.com, peter.chen@oss.qualcomm.com,
        krzysztof.kozlowski@oss.qualcomm.com, robh@kernel.org,
        conor+dt@kernel.org, krzk+dt@kernel.org, p.zabel@pengutronix.de,
        wesley.cheng@oss.qualcomm.com
Subject: [PATCH v6 1/7] usb: dwc3: qcom: Keep wakeup IRQ enable/disable balanced on failed resume
Date: Wed,  9 Dec 2026 19:51:46 +0530
Message-Id: <20261209142152.3389756-2-faisal.hassan@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261209142152.3389756-1-faisal.hassan@oss.qualcomm.com>
References: <20261209142152.3389756-1-faisal.hassan@oss.qualcomm.com>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=U5sHnuru c=1 sm=1 tr=0 ts=6b19640d cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=zjLylsKXzqFT3lpEvI8A:9 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NCBTYWx0ZWRfX+XQ/EAD8Rlyx
 XAfPvjSv5Rl2hyQPr1NNpyajUwE8hLhatfVipJUhhh2A0HLxTtW4HIGTA4VobAp4jeaz02NyDo0
 mKba384qg8rl/lBzvKc52fKmkPhhbcS/iOgCOGnr5k889f+hPPwwADjuAvnvR2MbvpeOFbkOKWR
 EV9mVJXWvfapnHmpCkhUV1nd2guzj17xPQSEQqPkB0Ck/xkwqb6YJAQE8shYLQOjuD67J4qG6c9
 OzblVtV7tpjUk+tpjXZAQGDscc9b/zg6AwYdpj+d+hGPIUdaJXChFvIWcHAUisgPb2Zpex/Tm6L
 tsbRe9r/1idHBG3uwuB3/B/h1157jSNbP+zIMnm+pTfQ8dS5JwD25YfVJyvwxQ7gk6dm3yvywqt
 gpXikTFHzuadKArNeRITeJwk37W8daFg/D32rN1GaYeklIvp095ujxv8c5S2V3L1YGKbMnHviym
 bYb1mHHKXm0MCMAeOjA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NCBTYWx0ZWRfX5kKs7/zFQpHv
 4AOKW24j+Lqhzef3pNJrJwPw0dQ5DG8Ae6ssqnWP4t9AbPaZJvh/kyV50K3lhQ+zgGpL26aXWyp
 tl2VSCO88MQ8PsRIrR3LX48eDQcmyts=
X-Proofpoint-ORIG-GUID: kM-uHrDvkowqy04HI14tmCauoMPS2DeD
X-Proofpoint-GUID: kM-uHrDvkowqy04HI14tmCauoMPS2DeD
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 suspectscore=0 bulkscore=0 malwarescore=0
 priorityscore=1501 impostorscore=0 adultscore=0 spamscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090054

dwc3_qcom_resume() disables the wakeup interrupts before enabling the
clocks. If clk_bulk_prepare_enable() fails, it returns with them
disabled. The next suspend returns early on is_suspended without
re-enabling them, and the next resume disables them again, so every
failed resume leaves the disable depth one level deeper and host-mode
wakeup is lost for good.

Re-enabling them on the error path is not safe either: the
level-triggered ss_phy interrupt can stay asserted, and the handler
can't make progress while the controller is not resumed, so it would
fire continuously.

Track whether the wakeup interrupts are armed and make enabling and
disabling them idempotent. A failed resume now leaves them disarmed and
balanced, and the next suspend arms them again.

Signed-off-by: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
Reviewed-by: Peter Chen <peter.chen@oss.qualcomm.com>
Reviewed-by: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
---
 drivers/usb/dwc3/dwc3-qcom.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/drivers/usb/dwc3/dwc3-qcom.c b/drivers/usb/dwc3/dwc3-qcom.c
index 850e377aaab6..9caf4608bf3c 100644
--- a/drivers/usb/dwc3/dwc3-qcom.c
+++ b/drivers/usb/dwc3/dwc3-qcom.c
@@ -83,6 +83,7 @@ struct dwc3_qcom {
 	enum usb_dr_mode	mode;
 	bool			is_suspended;
 	bool			pm_suspended;
+	bool			wakeup_irqs_armed;
 	struct icc_path		*icc_path_ddr;
 	struct icc_path		*icc_path_apps;
 
@@ -345,16 +346,26 @@ static void dwc3_qcom_disable_interrupts(struct dwc3_qcom *qcom)
 {
 	int i;
 
+	if (!qcom->wakeup_irqs_armed)
+		return;
+
 	for (i = 0; i < qcom->num_ports; i++)
 		dwc3_qcom_disable_port_interrupts(qcom, i);
+
+	qcom->wakeup_irqs_armed = false;
 }
 
 static void dwc3_qcom_enable_interrupts(struct dwc3_qcom *qcom)
 {
 	int i;
 
+	if (qcom->wakeup_irqs_armed)
+		return;
+
 	for (i = 0; i < qcom->num_ports; i++)
 		dwc3_qcom_enable_port_interrupts(qcom, i);
+
+	qcom->wakeup_irqs_armed = true;
 }
 
 /*
@@ -426,6 +437,11 @@ static int dwc3_qcom_resume(struct dwc3_qcom *qcom, pm_message_t msg)
 	if (!qcom->is_suspended)
 		return 0;
 
+	/*
+	 * If a later step fails, the wakeup interrupts stay disarmed, as a
+	 * level-triggered wakeup line could otherwise keep firing while the
+	 * controller can't be resumed.
+	 */
 	if (dwc3_qcom_is_host(qcom) && wakeup)
 		dwc3_qcom_disable_interrupts(qcom);
 
-- 
2.34.1

