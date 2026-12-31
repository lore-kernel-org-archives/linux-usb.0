Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798730443;
	b=hNVp/kcy9FdieZ4rVIPg2JlNiQsAp8zFZwu2DI8RHYHYn840sqGyg8fMxTCvP6rstHEV
	 Vr/UO1YMgzOUCOEV1Ra9O+iQU++JqHdu025Om1V8fj3eh7p78Nm0XBgJR2OLJs1XNrgmt
	 STwSxHnk6ycSyS+woGtxlUY9cGDiM2YnctsGLPd7K/Uip8t0nhM0DPIYFRWsj0FR3tE8P
	 L8rhW09oSMWRRWONjy7PrWC7EuJ3YXL1Mwiuh1NbK2UzdqL6YsVd5K3t0VkSfdLuJiZqz
	 i0jIKN3rfaUUa0Br19veJAA3c+R1G4nIk0efsPCeSKpow8mVeiT/p21F/5dElOegzDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798730443;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=SDEQQQfmAsl0rGxOY66XNrJVlIcaopMDu7yscuhXUms=;
	b=uogysFXTxD3Fe1hCFaD1UE7uTDfMrNtJ8YTHSAMHBlzelcKxKNtzy9sMcxYE33hwcIRx
	 +1CMVwTU/Npx7lEQl8ZKnWx06vd2fNNPF/Pa6bkAX5HKQ+5ZIF7Ywrf1/snzgZuFEKays
	 IaEqYC5YeIhdkqGKiUNIoAHtTX5pF4EtZ2I5EZ7xna2EpWTz85LF0z5f8z8+Dc9hpP2VW
	 kHlX7NXKG0ZnRWg7VAsirh6koW6oNtr/FeBQuauBXzla1z2xd1APFqYYZ3KXX4yeaYzjv
	 1R0c8KQN03SVyQNaUvD1pUG0L+1wtR/VXehznCYFsmi5Eb/xS8/Z7bUTSSqKUAXGlkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DuXPipiR;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AYmNYlPU;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EACCF606A31F
	for <linux-usb@vger.kernel.org>; Thu, 31 Dec 2026 15:20:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EACCF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DuXPipiR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AYmNYlPU
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BVCgD5r046794
	for <linux-usb@vger.kernel.org>; Thu, 31 Dec 2026 15:20:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	SDEQQQfmAsl0rGxOY66XNrJVlIcaopMDu7yscuhXUms=; b=DuXPipiR5YK1sV4M
	FUfdA9EvH8bcTfu8X6I5WaMJjc7UIY5DuEhhBQMTiE4uOfo94Tg7POo9f+mvsw0P
	8SOxD+wU5djwmOO8N9fOnOUodoxi6qUUpAz0PH6MV6XfIcymiTRjdBVDRclbjaS0
	XckKp6b3SVJaYANj2S1gUHCFJEG+jETiii3aCwnP1Ypl5smgb1MiaRTjdV4mtt0g
	y/lHwH7o4KxavvjSCaR3kuF/sLg2dKtYYwkjV6lbfFHZp/F2O4GbkeAEuavlJCpS
	0HBa/ImK8hm+WQfC5lDuctPWV46TnXISSqLIAt8yrTzV2ZU37WzNrbAuDfgdMSkf
	Dkqq/w==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jwdu41p78-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Thu, 31 Dec 2026 15:20:41 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93cb7f9bb86so1704169185a.2
        for <linux-usb@vger.kernel.org>; Thu, 31 Dec 2026 07:20:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798730440; x=1799335240; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SDEQQQfmAsl0rGxOY66XNrJVlIcaopMDu7yscuhXUms=;
        b=AYmNYlPU5NpQt2mRZVSklpPjktf1SSNfjUKhg9dzlf87yjwzhyIMwmIh6QXgY6Preb
         SaPlXJEgbxn+vKBhelDQgYrj17sO1E4VSYkPoDJZTBydqG7ZIMYAyqwEHujsuvp2xIxH
         K/3gq8eeWGKPVC0WcBy+JUoHg9zvUGZDuntmU9tZQQxnr+dMuXsPh/npWardGw4s+nLj
         172aCcVkPPjXWtbVnsd7W5BpocR5inrgHUAcg08842J4yUZQei2DXwxvOdT03W4rQ0qI
         HFqvUiQQdD0ErLibHh/Y7LKvW9IoG4/IBsSBFM3et9BceeRYYV+dhRzuh3GYiXwI4Ezo
         rp0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798730440; x=1799335240;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SDEQQQfmAsl0rGxOY66XNrJVlIcaopMDu7yscuhXUms=;
        b=e9hJpD3zRvDoYu7GuaGtD5sJQggyX8kHvSMbDLJB0O8O2ibe3t4F+EWFpUfoK3nVfd
         XOAcEuNi4s6vKJzx/+gMlwsHZM7ZhVwKTydVOg2MyeT1YzQbA2BVVJRm7JlJSc890mV6
         0CPLiI2zAmk+yTGE16M9n+1oBTXv4erXHWT5kDNYalyhsbkEoLdGV/JOdYKl8cSLRbRU
         xHtqSBXlptcM0aOMjq7EkGJC/y0o87iKO/XxdEWnpzz1Jand+g9NSED2Bgc3dBhGdsVl
         O6VutPRq71SWWUWbOwP1sxi6/7IPNmmJOcVf8Eo9wtSHU9bi6HyHONMbZJRn4lR+Zhsn
         eF2Q==
X-Forwarded-Encrypted: i=1; AL+hErFZdTgBrCreM3mMeIc2pRvPuEpjo4NrRtJNU0w4Hh6IwhtTt9aLEgE+jMBIPl6AHam2Hanm2m+fgXE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFJx9Fp6jNMNEup/hseeYi+9KXmvSSpiHWHUSHkAa3rmjGFlDcA
	1zRMhXiCa4g/3VSMsEOBVh3Ri5L8OuvIUtoWsR+6PAOt5hQ5Hg3TvW5mNYEwHaBHTRr2z3FmL5w
	UTCh16MchT3naGHfTW+InTlM48tIhVXHEVe0fOZWYMnW2pOWHZJp/+d3RCSz2LCY=
X-Gm-Gg: AZFdTZfVq+SC/r31KXbx62obz2KPtckt2f/ofchxYKvxUVu/8F8gYkQ5nC0U+/PTjq9
	LlUNy1nngDFVepoSAVPbcSNYMkrqqDLJ522iyBja02d1gUBSrFXnUXmaser35AmWpPqZldVB5av
	Q/CwKO0YOSVT+oYg2gWHl46Fe9mJTpzy6T+fAcbk/e3IkdImMT9MjsXNY1FXcmPulPrEeZsLE4Z
	DpAXTAjUVxjiPbgWpw31izIoye/4t8ZjWYs3qSvwHWFqLRAOG1BuiU97lsZCh5eEy6uWpy7xm00
	DXPSgbqeYM42s16qybQ71ebQEAxbyj2jrNca18esEz2PYUMSkoHigwoz9LsBR3ZrwqlblpB0H/h
	8MN+9hJ2IGrvW844X/4B97Ouio5d1BLSPhyid9xCMD4uXnJreSRpR0A6wQi+ybZA5sZtA+4EaF3
	BDIMtamx2Cpb9Wcpn7kxDC11l67NMAp9SsiFduY+dAPXsiBW3wQ1fK5UH+GDNxxEJdbwsNKqbI
X-Received: by 2002:a05:620a:2981:b0:953:de73:4557 with SMTP id af79cd13be357-9562b2684c1mr5369670485a.18.1798730439912;
        Thu, 31 Dec 2026 07:20:39 -0800 (PST)
X-Received: by 2002:a05:620a:2981:b0:953:de73:4557 with SMTP id af79cd13be357-9562b2684c1mr5369662685a.18.1798730439183;
        Thu, 31 Dec 2026 07:20:39 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3cb86e62c4fsm22841631fa.36.2026.12.31.07.20.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 07:20:37 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 17:20:16 +0200
Subject: [PATCH v3 3/7] phy: qcom-usb-hsic: do not run the sleep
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
Message-Id: <20261231-msm8974-usb-hsic-v3-3-d48dbdedb45d@oss.qualcomm.com>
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
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3173;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=/2SsIxhL+lKsb2y+Za8FdGjZkX8W0UDdgCVMzBvBKwE=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrNnK6ygJLVE+eOnODtoSMmuto+Ao5rnRdP58Eh
 giFZf0ga+iJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazZyugAKCRCLPIo+Aiko
 1XDBB/4tXMJ/h15f/qdbB7M3Qi1swCwIihUYJuinWkAVqFu+mbH+8aeIxWoMTPRZF2td9fiM5HD
 6W9yw9KFGYb2zvtJvpYAp2ZN2CSWxizUmefmGOOBMegK9herPe5r+jDtQ1PPC5cGCPsocJbA8Bv
 TioWxnW25Sg+CxmzIM/aPQqStUU+2ihZiYf8RiGR3XVHMI7RPx2MxGLk/xUpZtL0XQ5dQ8hWCjL
 jgCv0QRsOIJCPx+sTiUP8TYe31E+piQkpCkm0jyADJ91HjAncoS5Crv9g87NVJXlK1dxdlHqJFg
 9EgB0pEYvIVwKK7HkZYHCofC11lZKERiIg2lETow06Nq36Pn
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDA2MSBTYWx0ZWRfX+K5L5d/qeJz7
 iT6RoFPjOtBepGNx8kZ//FO5wiakMMgYtwbVcWzErDHEskd4XLTDlHJeECXgm0dMJAGqtJQKoXM
 HIZn7LYsoYa/SMEV2N27XdS7hQC4LmM=
X-Proofpoint-GUID: 1o7fGH6emDBYm18vsV9hg2ovVJmk505T
X-Authority-Analysis: v=2.4 cv=dPYzC+Zb c=1 sm=1 tr=0 ts=6b3672c9 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=sLAUd6rJZ43N6hTgV8wA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDA2MSBTYWx0ZWRfXyl/iIMmUQZnb
 CTBOeEzF+qff9p5Uay2L1CsaA3mKWNFmHo6M17U/ZmZuHK1biqR/83wqXhvsbpsT7+S2Av+sjRS
 aviKF9dnW+4ib7mfEDZaRNIKT1xW7zjhHHnXLyJ9mGEa5A5Pg+SoQghA+Bff1Zk/vM32bg+R35f
 vOhFX5oq1Q1BtgqQpJfN4uxtDo1RSv67Dp1AyNINZPxFR7kIRyS1s95VRhLR6QwKZU/AJU8cdVz
 ane1UIR68+qb41QdD3lt+YD+qHZL1C61U03JaGMJibCJK5PWfUKvuiRlkbIIpZ0NJi80sJ6pYlx
 V4Ns3CxpRYNGf/asxTscKj3yD0UG5cNwOlmR/StJuqGmoj+4PNgOKvUKtTT2t14TvLFBfAFy8jQ
 SdkxQBd//NAZ70PeMiecl/9iznO33DYHXzIyJ3ZvIEkXXe43pUh/94tU6JlfCfCZnowPvd8Ua8V
 7H2oO/lIXPc5qYxkQkw==
X-Proofpoint-ORIG-GUID: 1o7fGH6emDBYm18vsV9hg2ovVJmk505T
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_04,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 impostorscore=0 phishscore=0 adultscore=0 bulkscore=0
 malwarescore=0 clxscore=1015 suspectscore=0 lowpriorityscore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612310061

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

Fixes: 605b8652f7f0 ("phy: Add support for Qualcomm's USB HSIC phy")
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

