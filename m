Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798730450;
	b=xchZyat2H9reXx1GVDxqOfLO+7ZkVF/kC6KStfK75lDIfP0VTAAIlQg1cf8RjjoMvWBJ
	 iGNOevnHPAQYUyTDyGGINvM1g79FBEWetroe53cKngGs+XUaSfPPcczQ6gZBEcoMI++m/
	 SDCWkXtPr/R4+0fBntu6GlQ+BRs+q18lfWRfOBjSJwtt3qNTC9ROMbZu+0i81nIUHkZxB
	 TvWOUqbHbdeFDFcBslyJM2yIWFUupkc8AIeo3az7DITZ2ps/gEETfwm/TA+LjIjvl2gLr
	 xyea7o4GFQtaueVMh9Ixm+wgHmYrh3+C1aU74yR7XFrwNaVdVGK1Pr+d1TbrpLRg/jA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798730450;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=AmA1Niq7YgEpOa9yhZZUnmrvrjaS5rz57bBnneWT2gg=;
	b=kflptL801ff9YYKXJY0NCRQv12dx8RUJpmy4jYRdU9kuRMQLJmHCvmRlxKuK/JvN7UdE
	 WfDxMDCEnBqLtU4EF7AW1a4BptGX78wm6ssdRlU51J50P2ypgpsZd4CZkwu0uClrPssdc
	 9eqSJydaCc4BtwEU3tFy3GV0rAueKnQBi+7/fMyKG9IJ2wgPQ1icWynLRx/8ZEFON5gMJ
	 sZfvcR9O33e6OFQNONEGRjr/UZNJusO8Oil3yNUlUlNKh13KCGn29c7KUS8QbbyBKvNt/
	 kph9OkEkPdzEMwHMp4qfi/8c/8+1herdBGXEgcxiu+6UO9wQHhu/+kAa96dCq2B2qow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LHz+xL1u;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jZ5vxMgG;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37A0E606A691
	for <linux-usb@vger.kernel.org>; Thu, 31 Dec 2026 15:20:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37A0E606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LHz+xL1u;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jZ5vxMgG
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BVCgC86046762
	for <linux-usb@vger.kernel.org>; Thu, 31 Dec 2026 15:20:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	AmA1Niq7YgEpOa9yhZZUnmrvrjaS5rz57bBnneWT2gg=; b=LHz+xL1uYxah9k1g
	HmWKlCSwwTI9Hkz0IfPMlPIJJU/L6DRsHkl0UyyhnquboR0PCIAMfW/8VJ7zAdik
	TUJ04LlOiF1gMwmfcF1GibM6VOAsWrA0eECl5Y816VNc+dqlN4+UZYa43x+qBcI6
	+uTYCphT1Xi5rDWaUampH4i7qPPVgmbpB1E1t1ow7ONwqiispOsmUAVcx5dqJdQn
	WYh4wpjiJp7ECUR90CNpV9E6foGIauEepOxRLAT0STkKM3cZTqGnPrySbspOv+3V
	WSBtZEcRgPRRlHx06PX9exxjbk9ShehyoEgw6OIpZrJiuaSEzDVOTrVZAP6/Jx0e
	MpTrQA==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jwdu41p8j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Thu, 31 Dec 2026 15:20:49 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-95452706a02so1146045685a.2
        for <linux-usb@vger.kernel.org>; Thu, 31 Dec 2026 07:20:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798730449; x=1799335249; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AmA1Niq7YgEpOa9yhZZUnmrvrjaS5rz57bBnneWT2gg=;
        b=jZ5vxMgGjUAxP5IPpGpqKNCmPAQquCLAAel58ky4sqQr9NywV3tXzzoJiAEbv6O/xO
         D/qZO3FdzzCW9mq1BaPqv7IEAbvwBJ6/kMp/VRmra5Og1+GfXCBVUU4cEYwiTYNLMh8f
         NlPQ3qxuX00p08IUOw6YDcjUHA9HnhhOHI4qTN/1NyYYjWNa9S4HV4T7ZcHs8WA7KDIg
         2JATUUegc7EqveLSKuLpdwwq2LcIZHMwAnE3H1yVxlRurYYrdQ3XU0GpkpxZnRXpJp+E
         3hLwNcREc0aSTjXx6lF1s4KQWHl4mu+Ub6U5PZdYEOBWS83azvUtf3RoYt/mttRUnbIH
         89sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798730449; x=1799335249;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AmA1Niq7YgEpOa9yhZZUnmrvrjaS5rz57bBnneWT2gg=;
        b=BNtgo1i+mrSZzBpfl0Jb41A0BHEEHNmxMgSLO7zwrYl5T5PBiT/8t6kcmwclEmZd2s
         J046SFFscFldI/uWocHXeF1MFNP4dKpBF6b0C55UdMaL4U2ormxadLxJdjaKZerUb5XA
         C3r0wTbAiYaA4modTLbwwNc1XJLa2yscRRYUNBofTxeXzHQ3NvOv1YKFmLY1rqG/1eZE
         ZlojWirspFdBUJL6oFDaQOvKMLaO/nvnFGEW/r0f2385bsxxf/v43NlKEvrehUlKdzR/
         kQonoXjZbFomnoGJt4CtCq5B7zX9mWus0y9drBXrxwIPDEKrIGVOxuxntIYyn0/uTx39
         7EkQ==
X-Forwarded-Encrypted: i=1; AL+hErFvSAJ+h8VK31Qw9VpgKvTRHuKT9y2sJXZK+Cqa3Svm9iuXvMLBe1uyqbSuij3ldpeZlwiOWsafe4U=@vger.kernel.org
X-Gm-Message-State: AB4q+uF1ljqOrYwvPjs9e8FMVYM0hG9D2czUlW9oue2xa9Ggx235pfXI
	GpNEmb10dhU7raruiIOQ+vS8x52i1Yt7Gc/y+iI20yoSMoDcihmhBGPe48v5HlEX6OXaQbJzhGn
	3tWZH1UpxsK9nssnV+GKq26cMbJhOhs8U8asYoiO6i368vuPPvaAWQWMdHg1QMjo=
X-Gm-Gg: AZFdTZdBWvzpJ0aJqgEIG1BzTTVryIeuFOxA2i25vboeDVynb3k+UNym7wZu+9tdisR
	p25P4hiNYn2LBGKNKtf79nhRVu9C9nADh6OvcW/skkMZaOdiYCFgWYPNzSJ/OIbC8eiLa7q6tBp
	ZWaCw4EQq4TGw4mya8MmIZ8N0IZ4J+CKHZoaH+j7aArcTzWsGfeFEY5WLe2PGpYBc/XwcyQuSi6
	MrVBky91TllAFKoNQofeXrgLrdv63zODGMMvPBdlNWI2j/fJRqX7h9ZeAlvheXPKBz8z2yGuYtu
	5uXODImXozef27Q8Yq3w4ZOMrehm+dQMw+WmmStR/4VyaI2f+POEw94A5HoWMOIAy+yzP2lVAdM
	dkLOr7XFuOeP2XEF8MKHjl0iC93+XdMNbfAYvW286hHc4H4tSy44dVD3tm0Myh3cnvc4OkS/7i3
	riwxZUghtCufEaAQ/VFNmj9G3pdBbM7b89ZpD2K1PxEP7Mn/KUkD+tgkB5B3bC1dJ7Rn/IyD94
X-Received: by 2002:a05:620a:4506:b0:93f:17e6:6ee2 with SMTP id af79cd13be357-9562983dfb3mr5140931285a.6.1798730448587;
        Thu, 31 Dec 2026 07:20:48 -0800 (PST)
X-Received: by 2002:a05:620a:4506:b0:93f:17e6:6ee2 with SMTP id af79cd13be357-9562983dfb3mr5140926885a.6.1798730447979;
        Thu, 31 Dec 2026 07:20:47 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3cb86e62c4fsm22841631fa.36.2026.12.31.07.20.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 07:20:46 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 17:20:20 +0200
Subject: [PATCH v3 7/7] ARM: dts: qcom: apq8074-dragonboard: enable the
 HSIC host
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
Message-Id: <20261231-msm8974-usb-hsic-v3-7-d48dbdedb45d@oss.qualcomm.com>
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
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1982;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=sRkbT4F1d/1vC+U9g/w0b2nuDYxttY9vzg2u2aa1hV4=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrNnK+yXEcf4wSKSiF5SSvgImZsWuHmiji/ceI0
 nGGtNotXnmJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazZyvgAKCRCLPIo+Aiko
 1S/rB/0T8K+XoSXaP1HrMpR2ReAyOQnt7MTzL3ZUmWd+Q/vpINrXDmu1wd6YZoUbMQlyq/JeJih
 LmxSuYmaqGaRaFGEAFOzpRRe1MHIueojdYjLIZJYcQ47ZRQOOC8L1K0sDCwev5lvnHJozTbQXQl
 nxvDJ/y7d8HHu3Pt5N1NAceRnXo9GdtqsT74J+pjjwaWsUhWOEPXepdGeyWusETDOnHSc06dVE1
 6e2d9uqm1GMmtFedWr0HLpOXxT5lNf0e75hO8BypJISW9eLtDca9RbuYuPH/XAunk0BS+iIwXWv
 D1BR7ZP1jT3gBnEA2tSmUEro9l55eWI4bjBtczXl4xGgOtD9
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDA2MSBTYWx0ZWRfXwMrCeEma5a7T
 4CaW/3yqcB9NypC2YIAbHNUaoMKU6GqzRU4Ct8e1E3GQCnnZ6BHFqIqsOl+2kIXYpFUkrc8Pc23
 ROwOaCDvNNLa3yiw/xUU212deBwzLHI=
X-Proofpoint-GUID: g_FsSOEbKybY_P4S5W4VTv6GHufzwf8D
X-Authority-Analysis: v=2.4 cv=dPYzC+Zb c=1 sm=1 tr=0 ts=6b3672d1 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=VFyZVMh9rlY2QtTs7IkA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDA2MSBTYWx0ZWRfX2uhjf8vYYnaR
 l2E7VR15stbWsv+PuKA2jBLGkJ/hCjWNu+x3jKoNBbz7gub5aR0fcJGelcdZZdDIbJqpYk++Hj5
 I/O3mVjBVWcKAfmGPnKj4SBURmcTsXRA69DyfP5kgAHuyCGoEY0BABkY4eDj4Erlea1vQdJkhUJ
 yJTvb68p4hExcZWsVUu1Pqs0WrQ/mn0+trkpJK3NMRTYMe+DSsFXLKo6uz+3rGw4RmPnNL5QUVN
 qIl7YnSgMVzXBQedhckAdB+fGrKE+Vx9EKFuQXx/+XTXMR7+htsoEheZiQd4IEPUG3EOmScsbnn
 2mch2Zbrakkoxje1ZiOseNaU2gkvpTgCxMwfANtPt5ijnv9i6Cnlu75yiM0XOw+xIMLS9JA3vYd
 ou9Sw6+I1b+AFMYBX/TIQS3TfrpL5J1zske5LizYhbWR0xMbICW7MxjR3ojnNpcecUqjxt7gPPq
 FbHjLhvpONBRKlOnbdw==
X-Proofpoint-ORIG-GUID: g_FsSOEbKybY_P4S5W4VTv6GHufzwf8D
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_04,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 impostorscore=0 phishscore=0 adultscore=0 bulkscore=0
 malwarescore=0 clxscore=1015 suspectscore=0 lowpriorityscore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612310061

The dragonboard carries an SMSC USB4604 HSIC hub, but with the HSIC
controller undescribed the whole HSIC-attached part of the board is
dead.

Enable the HSIC controller. The USB4604 hub isn't controllable through
the I2C because of the board design issues, so reference it as a simple
USB device, describing the reset line and the supplies: VPH_PWR feeds
the main supply (VBAT) and the 1.8 V S3 rail the core regulator.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 .../arm/boot/dts/qcom/qcom-apq8074-dragonboard.dts | 28 ++++++++++++++++++++++
 1 file changed, 28 insertions(+)

diff --git a/arch/arm/boot/dts/qcom/qcom-apq8074-dragonboard.dts b/arch/arm/boot/dts/qcom/qcom-apq8074-dragonboard.dts
index 96d8f7eb6e86..acf1bca818f6 100644
--- a/arch/arm/boot/dts/qcom/qcom-apq8074-dragonboard.dts
+++ b/arch/arm/boot/dts/qcom/qcom-apq8074-dragonboard.dts
@@ -208,6 +208,14 @@ &mdss {
 };
 
 &pm8941_gpios {
+	hsic_hub_rst_default: hsic-hub-rst-state {
+		pins = "gpio8";
+		function = "normal";
+		drive-push-pull;
+		qcom,drive-strength = <PMIC_GPIO_STRENGTH_MED>;
+		power-source = <PM8941_GPIO_VPH>;
+	};
+
 	msm_keys_default: pm8941-gpio-keys-state {
 		pins = "gpio5", "gpio23";
 		function = "normal";
@@ -548,6 +556,26 @@ &usb_hs2_phy {
 	qcom,init-seq = /bits/ 8 <0x1 0x63>;
 };
 
+&usb_hsic {
+	pinctrl-0 = <&hsic_hub_rst_default>;
+	pinctrl-names = "default";
+
+	status = "okay";
+
+	#address-cells = <1>;
+	#size-cells = <0>;
+
+	/* SMSC USB4604 hub, standalone mode (SMBus config not usable) */
+	hub@1 {
+		compatible = "usb424,4604";
+		reg = <1>;
+		clocks = <&rpmcc RPM_SMD_CXO_D1>;
+		reset-gpios = <&pm8941_gpios 8 GPIO_ACTIVE_LOW>;
+		vdd-supply = <&vreg_vph_pwr>;
+		vddcorereg-supply = <&pm8941_s3>;
+	};
+};
+
 &usb3 {
 	dr_mode = "host";
 

-- 
2.47.3

