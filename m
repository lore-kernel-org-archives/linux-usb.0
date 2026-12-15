Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797360716;
	b=aE1cl3UBou8vHWJhZDKcZSF/TXu3dKrYKgTufFXjJRmogrAyM9ehFSp/9G77Gd/hNr5q
	 ESm7OikDXrgh5EHpWg4itrU4kQY7Jf+Hfe5G1BEp7/hr4KV3XzVsSIpOYf8noD2+Ecz/q
	 0nAkjZKBrW2/Rq1InAXcYVBFA1OrMawYxq237un59zs63taAeUFlh0vtnGSWE+pCtaWs8
	 k3pt7gmjcGdQF87qNJyWcmL4SW8WZ0+O7mxYKfxHuP7my56Vyzfj/2OJE9zF3j+XeIGpJ
	 J8JUUX/uYk7IgSb+S3s/BG4fyACWF0HgvriF08bSxIEHq6fUQ76/2wqQZD6ELgDfzNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797360716;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=vDn5SE8ArLtDI5vo5E0Gtsoskw+hjoHm9AtvJs3/vaU=;
	b=vdeZ91HX0IZdFN/Kemy1tUB1TiP8qPNdCFPbz3D/EcjIZphqMk79EejMZiMsY6wNf8jl
	 dJ2NozUTqhGycmUZ65ei20jhRZ/E1PPEAg/fCyNEpuoQNsbZe9xBha1LZcl5oyeaG9RBx
	 nenUdsotVNopvVpsNOr3PT09Qy22zlL+b2lty2fFzcdXTlrW7yM7T2PH+TYp7r+UCIapa
	 y+YDMqKBi5IYeFlo7A0ZTLbozOZNbSLqYbTEpmc/MNDezsWisGXfl+7+R4ZjHVUTPEJJd
	 MOAJ/08BuiQs4VC3Yh8EP3gUTwkYVuK4MIXWyQjveROv1I4WtCXI/aZoJ4Z/a/clZKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mwoAo77G;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bgzbd2Z1;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1669606A326
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 18:51:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1669606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mwoAo77G;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bgzbd2Z1
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFIe2TC2028486
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 18:51:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	vDn5SE8ArLtDI5vo5E0Gtsoskw+hjoHm9AtvJs3/vaU=; b=mwoAo77G24+Ll1Rr
	PxaLhg6k4H790zmv9z63Gzj0Q9oCPgMKgCr+aSyN9PIO6riKpj9j5qhgmAZ/0Dyq
	E5eGlv+y/NKMmLnMO+guUspK1szhfzILLDl76VA1fnAjv1jf+QeX44+9VyVPhF7c
	P0YetYLOwkQvwUb8ZncRpVEBYq196Z5HT936xXVFgmNgcPGzClbh7djadGIL0fed
	SZaaDOevg5bCTKC0sNdrWCGqlbKOklAQVhVXWCZXjpaJY/RTfKuDYf8n+hiUw9yh
	Te5mIgUkQeo0/k3Fat0XWx8oRYz+TTnJo8SBTD5wSA1bJtddxhBvFvYFO2/kBacc
	We33ww==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkb1f01c5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 18:51:54 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55eda8eedfeso14282241cf.0
        for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 10:51:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797360714; x=1797965514; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vDn5SE8ArLtDI5vo5E0Gtsoskw+hjoHm9AtvJs3/vaU=;
        b=bgzbd2Z1RKB5JccDJrqux9QJzQw9mmPdrAClscvLgmVpB2Mxmx9+KFJFmSaRL/R2Dc
         Naj1ubrGJaN4XrRKmUKC4YrJTSFXSxGwnmC+fzyim0ELbzgLIfWmUrAp3trn0kjPnFv7
         d21mMuElJKkPLurnHBzi7g+U/Q9ZNN1w3eEdAqio0uLeDQY8XNlh0COWwKFgYt8cVu51
         0l3pYUmtUsySZMOlUsCtaWJ83mTpjuqepXdDWiq0Mz7RTqmMaRVUJXJurzXEwu8JelcM
         HvzYXVwVDDqKTDKr6GBGAngXHUJm/ORw2ssHDcoDHAlQHD93aD72zfF8jYukneCOm7IW
         TCNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797360714; x=1797965514;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vDn5SE8ArLtDI5vo5E0Gtsoskw+hjoHm9AtvJs3/vaU=;
        b=KRq6hYPqATsGuxeiUzcO+ZhCvZ2yr/16Q1MpDvAkkOpUE8C1DkHYShSB+0Wxddq3g/
         W0pNk/yE3xwoICyLA7vDIkfYk5ZB9KsJiGDPbkJr+H9NPQvuzGM/bs8xgdG/8+a1cBls
         vI7JYtdedt2RcThLhka3Pdmm90VeJMSsTwtMbUq72qW/2AfFNfKk+jKEBXkbX7LLe42w
         3gyXlyNPgxeP1ElxK3KvqHCCThFnMW0XpH9Ogj23PRLoVfz0He+WAwtopPWBvbXkBfez
         zNWOCchVNyEtJ4Jzd9qFi57yAgkcPBKt31I/P1vNb+5iWhYZx2053BhD6uj2JiB2EJlb
         1w1A==
X-Forwarded-Encrypted: i=1; AL+hErFfk/IylIWYZTbTyszkXG7tTmIZ+wZkoYZkCwkEbeiGmUWBxF0c8zX8rEhJ+nOH6y9RJHvr6qAHFaE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHUILZJE4LI53Y1fKetd9MhO8Vp+0eQ1NwPXcV5s44sr1y60sAw
	Tai70suieqt25pEpWc1yRw7uM3geT6gbHKp8lUW8bqKvqH1n1Psf5vVLyKyeB/p032jmizYmmci
	4stdh3JdEjAC2H0HJAtvobQcDBHysbY/v2yI7UIApQM8sbxNWOVM83j6g3tBuGwo=
X-Gm-Gg: AZFdTZeYWvNXIXcTxLKqOSyNA+8skflHj9y2RwLmNtGuhFBoyFeFLieiFlAaof/rEBH
	q464n3etqAmUsjNFgFzB5k8AurGoE3S1U5MD3s6ywoQrGUX+9PKThwL1v7KnUZOxMIqaewtlVec
	OZSAYAxHQ9Bi7Fxgn6i2DfIbMVtutqxrdZXztjXkPD29Ikk0IqU0bLZyzBJgHDKrfCVRk+0rErg
	VnBVkcq8BManDLuE9T0YYrSCvhHcxQfOw5Hiu1Lpl1+m2Ik/Eu7/kVc1wTqrJqjOU+05Nqecgg4
	rKAT+raJO/9vXyKs2IgQ+t5HGaDkdKc6ZptVOXXopDlMD0TVOgSqZmPLxgKUruOCs1ZdllBKB9J
	K1/huOZGjtPpJGQZzsJF8uZq9COVE7alYLKenB/qm9jCKPV3VM7EFeD3EJoQ61TC5m22MaKkDrM
	XV4uZhNYVo6k7spx6YCUMQ3OUuPPyFR9qjQ5gBoOAy07bzUqVzaCEDtBgG2btDw+DvOr7yzkf4
X-Received: by 2002:a05:622a:30c:b0:55c:fa5a:b232 with SMTP id d75a77b69052e-5603da94f5amr6379541cf.4.1797360713928;
        Tue, 15 Dec 2026 10:51:53 -0800 (PST)
X-Received: by 2002:a05:622a:30c:b0:55c:fa5a:b232 with SMTP id d75a77b69052e-5603da94f5amr6378951cf.4.1797360713264;
        Tue, 15 Dec 2026 10:51:53 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54046a6c0sm647788e87.81.2026.12.15.10.51.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:51:51 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 20:51:41 +0200
Subject: [PATCH v2 4/8] phy: qcom-usb-hsic: do not run the sleep
 calibration clock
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
Message-Id: <20261215-msm8974-usb-hsic-v2-4-f0ecf46d43bb@oss.qualcomm.com>
References: <20261215-msm8974-usb-hsic-v2-0-f0ecf46d43bb@oss.qualcomm.com>
In-Reply-To: <20261215-msm8974-usb-hsic-v2-0-f0ecf46d43bb@oss.qualcomm.com>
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
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3103;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=TwP9ecNru2zXPsHMK6o2mjAltAxVedPWG2VC0+hd1Jk=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIYw9VP9cpKIJnACXP9gqEVfRkYteWo8kz3zzA
 6huSDwVNJ2JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayGMPQAKCRCLPIo+Aiko
 1ZzoB/9v5g5uZNYmbEF4QK120u/2CGY8VZcGR4KrMrZPdR6VzFczEg1Yk00FTsMBp6+nmgfiEl+
 w+7NgNBkmrkE4zZbxXthIrNIxA9GokplAxHlvh3TxOBqN1ugJ031YmYKNWNF9qPEpu8z3Kkqf77
 6aE2TwZSGG+/136Rm6iQUom4INYdUviTMMoFoUV/qxU2vLKP4uYBnvP/6/78CNzF5uPMXBsAtgm
 VSR6DzhTPzpDPjv0FMRRo19CB2cBwuPLm6X624lImeCin/g2G8TSzAciZCJw/UqMOC4kLaz+4x8
 7QQZrVujf2t+ch0jarFbVcCQSQQ7Vxf12awM0V9+vWbBRGA9
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: BQKvGMXvI5cpXR7WoK0AJoFyjrgaC6hX
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA3NSBTYWx0ZWRfXwAasZiCzsegQ
 ABcPQgk276b9HDqf8QnnQumwDRSaEHY51CAAKOvMKNWA/05hsM0LUq+yT7EMXRf25qr+aaWRE4D
 uzI2R0mwk0ohFoREBuvTC4hf2jTNwGvpgNiBDXhMqDsw9NYergnIUg1GM0FlsSP7sVPlGMnMdm5
 gRCTKYmNM/sujWVELh1VADA/ubTZwJFbHSY/JAkBql06xPbIdMQfhk1wbBr1B22W+eVTtPW1dxq
 d4TuRlvqwon+9v/tmbdBTZ+c6mlUGU04y950TkW2NmyeoFXu2nmTeumK+LVuIcKe8CAwU53k1BZ
 4/vN2U65c6II6DmM4fcV7XldVKLXAHG2rVBIuT760FISSNgLj+ME3dIAbyhXyiXnpUBRLuoNK8A
 cRRSTxmHDm5rdjbqqaeWGBtSeOEGPd+GhbanE6S/rj6yK2HuVlEFQEV33V8KvOxu6GDZJGXClXx
 0XShuITloIr78AotJ8Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA3NSBTYWx0ZWRfX7nUD1IlzXCym
 XLFkzX7gz8sq7Hd7D8l1ncSZEXHoda7KIZ1DEnQUuqaEOX1I6ByHpZoe2qwoX/QCajiJvEcJZ6y
 HXXRW9GugYOuwS3AOt0grSfKB529VWo=
X-Authority-Analysis: v=2.4 cv=HvbjiETS c=1 sm=1 tr=0 ts=6b218c4a cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=sLAUd6rJZ43N6hTgV8wA:9 a=QEXdDO2ut3YA:10 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-GUID: BQKvGMXvI5cpXR7WoK0AJoFyjrgaC6hX
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 impostorscore=0 suspectscore=0 lowpriorityscore=0
 clxscore=1015 malwarescore=0 phishscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150075

With the cal_sleep (32 kHz IO calibration sleep) clock running, the
HSIC PHY engages its sleep calibration: the strobe/data pad
calibration converges to different values than with the active
calibration alone, HSIC_CFG reports the sleep calibration state, and
the port no longer detects a device connect - an onboard HSIC hub
signalling its attach after reset is never seen (observed on the
APQ8074 Dragonboard against its USB4604 hub, by comparing the ULPI
register state against the vendor kernel, which never enables this
clock: with cal_sleep enabled ULPI HSIC_CFG reads 0xab and the pad
registers 0x0f/0x0d, without it 0xa9 and 0x10/0x10, matching the
working vendor configuration).

Stop requesting and enabling the cal_sleep clock.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-usb-hsic.c | 18 +++++++-----------
 1 file changed, 7 insertions(+), 11 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-usb-hsic.c b/drivers/phy/qualcomm/phy-qcom-usb-hsic.c
index 492559c5aa01..46f3a64f728b 100644
--- a/drivers/phy/qualcomm/phy-qcom-usb-hsic.c
+++ b/drivers/phy/qualcomm/phy-qcom-usb-hsic.c
@@ -20,7 +20,6 @@ struct qcom_usb_hsic_phy {
 	struct pinctrl *pctl;
 	struct clk *phy_clk;
 	struct clk *cal_clk;
-	struct clk *cal_sleep_clk;
 };
 
 static int qcom_usb_hsic_phy_power_on(struct phy *phy)
@@ -38,9 +37,13 @@ static int qcom_usb_hsic_phy_power_on(struct phy *phy)
 	if (ret)
 		goto err_cal;
 
-	ret = clk_prepare_enable(uphy->cal_sleep_clk);
-	if (ret)
-		goto err_sleep;
+	/*
+	 * The sleep calibration clock must not run: with it enabled the PHY
+	 * engages sleep calibration (the strobe/data pad calibration
+	 * converges to different values and HSIC_CFG reports the sleep
+	 * calibration state), and the port does not detect a device connect.
+	 * The vendor driver never enables this clock.
+	 */
 
 	/* Set periodic calibration interval to ~2.048sec in HSIC_IO_CAL_REG */
 	ret = ulpi_write(ulpi, ULPI_HSIC_IO_CAL, 0xff);
@@ -76,8 +79,6 @@ static int qcom_usb_hsic_phy_power_on(struct phy *phy)
 
 	return ret;
 err_ulpi:
-	clk_disable_unprepare(uphy->cal_sleep_clk);
-err_sleep:
 	clk_disable_unprepare(uphy->cal_clk);
 err_cal:
 	clk_disable_unprepare(uphy->phy_clk);
@@ -88,7 +89,6 @@ static int qcom_usb_hsic_phy_power_off(struct phy *phy)
 {
 	struct qcom_usb_hsic_phy *uphy = phy_get_drvdata(phy);
 
-	clk_disable_unprepare(uphy->cal_sleep_clk);
 	clk_disable_unprepare(uphy->cal_clk);
 	clk_disable_unprepare(uphy->phy_clk);
 
@@ -125,10 +125,6 @@ static int qcom_usb_hsic_phy_probe(struct ulpi *ulpi)
 	if (IS_ERR(clk))
 		return PTR_ERR(clk);
 
-	uphy->cal_sleep_clk = clk = devm_clk_get(&ulpi->dev, "cal_sleep");
-	if (IS_ERR(clk))
-		return PTR_ERR(clk);
-
 	uphy->phy = devm_phy_create(&ulpi->dev, ulpi->dev.of_node,
 				    &qcom_usb_hsic_phy_ops);
 	if (IS_ERR(uphy->phy))

-- 
2.47.3

