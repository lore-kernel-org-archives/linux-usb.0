Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796826141;
	b=x9QxOT5+HJsfdgYekbikYghj55kI3PmTo8/0NBWTfDd8no/BR0LPSW9R7jI2HC/ZsMG5
	 yUuzHMP3jL+iDiM2OIW9nZI8aoBTIA9lFfDE/CvmzhhHZOmEcGOB/daNNwrAIiyYCG1lH
	 NXAnAyAqUEQ7DFfoCMEOFgI09A+nNze/LziCH3XjgluAqxusgaKcQGtWLHOunmVfquxon
	 VeR2EQ3t76LWhiH9t6alxy1joIAicAPChTtVHNs2yFT78iF/jc+s38DgNoA9IdO2qYtuM
	 Hn59ooM3adOibleUyiDoeY04Kcwxy+NiDOj8upkVx/6k2TfUcS7ACBSINo5gmNjikAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826141;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=NsQHQ0Ntkq2NdOmpzAqPVNoGJ1LKmF2K1057dgwlzoI=;
	b=MnqMHbeAJ+10tltS1D+rB30RyVViLJD3s3i1ndGtgOWoPMFR2Cc5mZoVHhjmNwLQrubs
	 ZT0LwM3mbTX2q0gmcbLcs8lhbsiCkYx7JQt9swEAV2DwXmENg1pch6fxeTCB1AsbEQL9R
	 /+2wwGq1eypkBg6uDMvmv7QYx80xvYwJmAoS49GPwUYkvSznH6RXZK+J+D9srTP2RTRsN
	 5r+Pona89CRWox9t6lGj40mLKyJWSu7J4w7BNNRsqGBlPA4D5gjpjfwIl2dMKZxyD6Ogb
	 qP1IpraU5Gtv+15aKdLjUkQACN2bp6IwlgxaDiLGfnCV26O4A526BqRpqeJy2FVG/Ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MM35xoZX;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HyU2ZRIz;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9FBA606A69B
	for <linux-usb@vger.kernel.org>; Wed,  9 Dec 2026 14:22:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9FBA606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MM35xoZX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HyU2ZRIz
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9EMGUU2019493
	for <linux-usb@vger.kernel.org>; Wed, 9 Dec 2026 14:22:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=NsQHQ0Ntkq2
	NdOmpzAqPVNoGJ1LKmF2K1057dgwlzoI=; b=MM35xoZXh+mP+aGlbBz+JuwpDwo
	iQgwlhGHAcbFwTz+tHyjkk6PW1wL2llmKORbpAEb1GFSgsgyI3ZOE3S1RVZKn9Pu
	j9Ti6biJAI/9PJH8RMifWVbGvca0Whyt//Xeq8S18PpfCrGNA97r34mP8RMe3NzM
	kwYNuT3Oy6swT138o2kgF3N1hfXt8u8Rj7Xr7lYeyLuAhErmlIOgc4PiMvMuVbqk
	vRSF8YWD1H6bev3c3GFydlE6s/dVLo50PISC3YScPZ7ssMLdMDE0dRGPkTeuYJW1
	ztT0yZGzBJ2YoXzu6WQImF6qNomWIuaKQZ184Y/3tPHJV8HYwGEGOFrrvNg==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8pn8013-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Wed, 09 Dec 2026 14:22:19 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f040c6e0ceso8602375ad.1
        for <linux-usb@vger.kernel.org>; Wed, 09 Dec 2026 06:22:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796826139; x=1797430939; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NsQHQ0Ntkq2NdOmpzAqPVNoGJ1LKmF2K1057dgwlzoI=;
        b=HyU2ZRIz+6Nu4xzrBTPAKoAiXn+DiGC/AhF+ow+e7pagg44Ygq241nWiVYrQZx/stI
         eLLHMQp0KXSwQ/gIN6EJi06irdR6k4sXkWVGBbMQk7mdf4nCRLS+wmbljkTk4PC1sN6d
         xN/S7+QkxVylhfQUnP6p1AGhfSURPjKINe0otonARn0VY3qbN91wW7iiIQ97rWzfIXa7
         uGHgJZPby1MEBIvRMgJQUraVzbIa4tFX4BxfYz3vF0LfWM29iErySLc3RKOOWo1wgKKK
         FdhK0krbmpT4rJgy4P2mNITRXBIaHrAni6LZsNhYFrIc/KmmTUWc0+tC6ih+vJpH26gA
         m8IA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796826139; x=1797430939;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NsQHQ0Ntkq2NdOmpzAqPVNoGJ1LKmF2K1057dgwlzoI=;
        b=CLMJ5pTfdlsGjME3mw6u9WFhraWmTmW6zYP08l92fjs34c5oCAk3u2F29HUuA64hFG
         Lw6fi+xfoVYEg7zDHKU12BsnlkwbrtZWToxoSYtKc3B33GF+n8ocG/GNeyr9bU9g/29R
         EPYH1h5AhFTtKTgyK6Ivy/N1JV2w7m1AJmm1zF88u30iiFdKSyJIiCuUpaF3NUIpxGFz
         HlVexTyIu/Hgv/RAjuR/hHOUSFGJOTCwx3lc7D1jpK1t6YY9U5IVm6mDzMbt+9FPU3mO
         2WgFSW9QpKAZjyfALN4x0nz4fyr72L6TcNv949xkL53gPSKytYNVbWHCXEe71LW77I1h
         omDA==
X-Gm-Message-State: AB4q+uEIAoSZXkPkYoGbxjFXjpkBHRn71B+3h5fE1q4srh2XlnzQ4T8m
	l0UOdC/8rbFpu6z1GAwBvcs1VFpLQYv5JfLkoIMLRRqcSBvu/BRTx+p8FYLyPluv3uQTJn/XZbw
	FG/YtlHqqd0Q+7x88Zqut8in9skskkmjw8ccgOU7A5feBQPgHYv9fXE86yp/GeQQ=
X-Gm-Gg: AZFdTZdCUUIr8se3FYLuI7iI3/ZaZN0gQ9ZToAMM9RA5nYhJODxjCxqjP0n1noMWdNm
	I10oLqYKD/c76pNnE+Om5i/EXB9XQN8T0/XVd1PN91+jx6zxyiIQPjWQl7OMbhM+DoVhkZCpohT
	hC2HEbR0/b8S0I7DZd1E6PoNPsIqSMNCP/T8HkfnByGyQtefRu9f354+nNUhqJfgTLPR+GBQelt
	0MbZ4h3K+ZzQNVY79392kB3oYNkp9/sFqIQ+AVkhup+Z4bV/tSPJHI2WsSUJy0VdhYHdiDg4Su6
	J0uLreaMN9pGgXndLW+6j3Je3IQZUnsfBTLcBimBn4RToTQlrZtYmBs3pItUqS+mejaIdjFTqt1
	9EDnm3Gng7FEWrTXdBbbyGpnkGkwEFFElrGzqOC7vjo4zhOZNKw/HgSfzSKerkzGXzECVdn6Yjc
	X0LPaxjg==
X-Received: by 2002:a17:903:8c7:b0:2f0:20cc:32fd with SMTP id d9443c01a7336-2f42c53b58bmr30154945ad.51.1796826138563;
        Wed, 09 Dec 2026 06:22:18 -0800 (PST)
X-Received: by 2002:a17:903:8c7:b0:2f0:20cc:32fd with SMTP id d9443c01a7336-2f42c53b58bmr30154515ad.51.1796826138013;
        Wed, 09 Dec 2026 06:22:18 -0800 (PST)
Received: from hu-faisalh-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b587dsm17421915ad.26.2026.12.09.06.22.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:22:17 -0800 (PST)
From: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
To: Thinh.Nguyen@synopsys.com, gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
        krishna.kurapati@oss.qualcomm.com, peter.chen@oss.qualcomm.com,
        krzysztof.kozlowski@oss.qualcomm.com, robh@kernel.org,
        conor+dt@kernel.org, krzk+dt@kernel.org, p.zabel@pengutronix.de,
        wesley.cheng@oss.qualcomm.com
Subject: [PATCH v6 4/7] usb: dwc3: qcom: Restore VBUS override after system resume
Date: Wed,  9 Dec 2026 19:51:49 +0530
Message-Id: <20261209142152.3389756-5-faisal.hassan@oss.qualcomm.com>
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
X-Proofpoint-GUID: KMlDAf1obXUO__QlY0UlF96DMVb9qRmn
X-Proofpoint-ORIG-GUID: KMlDAf1obXUO__QlY0UlF96DMVb9qRmn
X-Authority-Analysis: v=2.4 cv=W+etxhWk c=1 sm=1 tr=0 ts=6b19641b cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=IFn2jvwIVmFqnHeiHmEA:9 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NCBTYWx0ZWRfX4iqqZcmeCCgl
 P6ow0xGEpB8zeF9FwE7sz0pYxTndoE2p2xSJ5DCUPUmIjm3l0JCyEiLy1/MhC1V8CK+L+nqyd/i
 96Y2NgjzyEHAfWtP7JbhR6i19C5i3po=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NCBTYWx0ZWRfX/ORWC+iArO3t
 nAgHRavmYgMJRH89KaNNQ9WC6Lz2iYsq8jhgOPfffVZpcZD3ieYaZOoSnhUgWp6fQZSPia/tHU3
 izbcAaVV75t1UNHYyfKNq5HmsSXdYymnhCP7vf0CbybZ2PVeqvxohXkOdTY1Yuc3ZS02XKKPjyP
 Dr6e8CuxlzLQGh6rJ1428ylmuHrNyQ7XS0JprHz9bZfm1PS6Afw8tXJ6C34X6pURFQu8Dnf/OAw
 GFirIrCwoYPgqzXCK2bdxteYU7x22QquTyb5UcNcNWMJkNDlAniJ+u0B6COSk3p0ShW5MNygPNm
 4iIadIu2DKi2aetaMZIhxDAbTKptnz+ft7auORcdkQYq4ZlY1xnrlQHs6ONqwIfOgi5Dok3Crrl
 LhOkM4r/bHgtsSHWZUUoFCgjhoX0z0xr6a0+nO7+XG3qxBta94C3LSFM6auLJba+aku0AljwVGq
 a1vjE2ZiqTTmmb8dw6A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 adultscore=0 malwarescore=0 lowpriorityscore=0
 phishscore=0 bulkscore=0 clxscore=1015 suspectscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090054

The controller reset on system resume returns the Qscratch registers to
their power-on defaults, which clears the VBUS valid override that was
set up for device mode. Without it the PHY does not see VBUS and the
gadget fails to enumerate after resume.

Re-enable the override after resume when the controller is not in host
mode.

Co-developed-by: Sriram Dash <sriram.dash@oss.qualcomm.com>
Signed-off-by: Sriram Dash <sriram.dash@oss.qualcomm.com>
Signed-off-by: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
Reviewed-by: Peter Chen <peter.chen@oss.qualcomm.com>
Reviewed-by: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
---
 drivers/usb/dwc3/dwc3-qcom.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/usb/dwc3/dwc3-qcom.c b/drivers/usb/dwc3/dwc3-qcom.c
index bc2549923ec5..f718460936ab 100644
--- a/drivers/usb/dwc3/dwc3-qcom.c
+++ b/drivers/usb/dwc3/dwc3-qcom.c
@@ -487,6 +487,14 @@ static int dwc3_qcom_resume(struct dwc3_qcom *qcom, pm_message_t msg)
 				  PWR_EVNT_LPM_IN_L2_MASK | PWR_EVNT_LPM_OUT_L2_MASK);
 	}
 
+	/*
+	 * The reset above returned Qscratch to its power-on defaults, so
+	 * restore the VBUS valid override set up for device mode.
+	 */
+	if (qcom->power_lost_in_suspend && !PMSG_IS_AUTO(msg) &&
+	    !dwc3_qcom_is_host(qcom))
+		dwc3_qcom_vbus_override_enable(qcom, true);
+
 	qcom->is_suspended = false;
 
 	return 0;
-- 
2.34.1

