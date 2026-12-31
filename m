Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798730445;
	b=T6hlOyoMcsJh0KaP9H6xf4af0mccSkAHO/sA7hew8hgBqcLwHdbZrMDqHXKzitp7BCIO
	 xjtiM9OonrwwpEM3zFM7VbQoUBj2YQ9fPodCVjwoVmgcESs2gi0yDWKcenxu66BXPZQdv
	 yW9nHzM2+gkzq8qmXYUyXlFYlFM2oTZDH/C1C1/LAgAGWHS5zgIIi+5Mfg5aRqPJ56mh+
	 FiH1dNvTgrgL2y5xPWd4/8BupkjQcehS/4X08lbm2IrwtVmZi0bXoXBO5ghyXn2dITT+1
	 cJFoDVrbi4NQEm5/UoxIsY269RPtqEgLOz4UmDYcjm2UA+gtdEJGvfGfSxH2AsbYY/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798730445;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=kW2wyaQXY3A8VbA87FIqHB/g8/KPZXPubsqJ3+SBoDo=;
	b=Q44vX+CPuIGhxS3BPt3L5ko4UQqYkYttSNwXgtYgM35f4GY+hCxVKv3O8l/FxTwWR6J+
	 D1FW3w5rjawuLauMVDa8Zb/F2hgC3mcKROgaOG4NqaDhbfq5J40iYQpF9i6g4UeG0P0oV
	 lyZ19p+/SKJJHfNqvBjFBaBRLIwPDLBIV899tSuCOh9Di/GWCw91Mx4mY8LKlNfkKymd/
	 NzXlEz0LYN55yNRpQQjI75SSet6GgRyZTYC440ZX7C3DoIeIH0fvSGj2Qb51k3xBHQ0Ht
	 dhdcRJ797P7rxVZ7zh1lKzEFbz3p/aBc9ngQxe+SJS1qLZEHTOdh1j9gQTE+RXAJJNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Vp0n+QPM;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Yn+GIsTF;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00654606A31F
	for <linux-usb@vger.kernel.org>; Thu, 31 Dec 2026 15:20:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00654606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Vp0n+QPM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Yn+GIsTF
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BVCfxEC3021437
	for <linux-usb@vger.kernel.org>; Thu, 31 Dec 2026 15:20:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	kW2wyaQXY3A8VbA87FIqHB/g8/KPZXPubsqJ3+SBoDo=; b=Vp0n+QPMAkgrO/JR
	RPNwajg03AqYX4QdCBvB2u/ry1u5TbEbel7X4eBn/zNLISGXkQ2GiugQ5tcyuFB8
	+5ytBlwiCrtOyAFVpzsJatYOqty5lI/fbl+NbHIoZ1rLP0SX3tq7OCCslYx7+J+E
	XYXR/sRDZDBWivECJDirYMbyr8YyKEQPA/yZVYXv7HIq5OvO8UscvaFVtIdjqT4C
	Ww7vyIOebq77KnY2YjL6IRuDVvtzvehoRj9ox8cJ3HLz7ocWcdEYn3ZRYWET1qGT
	2zUavbx7CKaEiURvHDvlNG2uR8Ah81PCloCoPRJnw5ZjSfGCl4cuMrdeiHg17jad
	fszoUQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jwcjqsth4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Thu, 31 Dec 2026 15:20:44 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-95446817e16so1445217985a.0
        for <linux-usb@vger.kernel.org>; Thu, 31 Dec 2026 07:20:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798730443; x=1799335243; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kW2wyaQXY3A8VbA87FIqHB/g8/KPZXPubsqJ3+SBoDo=;
        b=Yn+GIsTFuISPkRipL9rpDSdfvwOY5rDTDpqPeKJJAa01KayMaOiZWYLedZ0f8+LkOE
         XfrBGr3kpXKOxNnNU3aNBCwMc7VSv6XTJ7iH+bxEeTP5oKnO8okBjUUfKIM9dsN7piaU
         EpO2+KFmUFAj1yxZdll+ZPKzJFkeGYKVX72M42e9YZQM0T+KyOBkAlframXAbAh7t+ie
         JrRzdsHIsQia2naPUrRFqQkaFN1K56ryb+OxFoo86aLUa5wmLUvEDU+BiBjWVB5VnjZs
         NsiEJ996+bRPmu4AjD8s8PZ8TOIZWo3L/nwD18WNGgudeUvDObvpldnDRnnG8YwdTuoe
         cu0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798730443; x=1799335243;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kW2wyaQXY3A8VbA87FIqHB/g8/KPZXPubsqJ3+SBoDo=;
        b=a/+wKW1HnU5AlFLjydeDFcUx2vQmBnpGIq8jahCNE8gLZNcHbLqfIHKKWy7hmkA6vV
         Cvcwzt7yqHKUWdy9Me7pgfsEd6uj7AlHFpDFA0uyFwArBZA1Z08QxfCgL3FeqFd4YPhw
         qI0SBSmrp1fbJF0shJdYyx9KJURaT2OfI2ryYnMdGZBKP6YkEyGUj6RJlPQ0F7dmPJK0
         8gScKExM+WHHzeznRdRrbEbxMTLyuRdOjj9+KwCZaR0dSlcmixEUVQP9QdPcXzgmXBmS
         URdLmWGnfJNAdwzLhfhe0uESyGq0ktE0rljLJDc1xTyCnMXs6fy6qphzuOeAMyAUWJDh
         GmYQ==
X-Forwarded-Encrypted: i=1; AL+hErHXRAzN5rWzA2ruo41EmFfw314QRUd7rBVKwA8xk9NSEjMwBVZ0U7t2uicrtecfOYR9dsctPMc9ziI=@vger.kernel.org
X-Gm-Message-State: AB4q+uG1ht8lW9ZVS6El1FhcXcgomlOqq3tNp8pZO16zaeU1P46d7fAy
	a4rDgmKmqLXZ52/468WVYDOuy+9emn1ewZo8GRgUyta6hUQIH0xyL358Q5hSDvSomexlVqmvMOT
	DrSc1hMXhbasV/M5lulRHGmXjxTAPOMiDo4aFi23Gl5L9+FRq4QXtq3Hv7zL+e3M=
X-Gm-Gg: AZFdTZd+Zy8Z1/ZQBxI6zRePEKt2zthFsEpcqtKKhss6GFkQ1m5esAVznqpe1MXKeY5
	ivmapsTrOz5BWvXYaLf7jGUcdycHRptQi8TUSe3TKJgAWlb/K9E27y9F87YJ1WVKu/Aw2N4J6eo
	l/cP0VkqMt3FM8kDGTAQSWrD7VVNhC5rTHR7nTJMuNKsCATXkpfjdp7NgrrpBSahYW4ikssQqFe
	tnN9ITNbwLJ85UDGGSV0ibIlieEWIDE/UBiN3+UZN7tTRFNUjB9blrZBVG3hxwo4/URc2jg9qGM
	4ZO8qQ6CcY4uM4py0ERX2cu1695zfGzZ/9pIhLXb61TuIWTxz9gwJVogkNRmjkgPqF8MKiJ2Cmk
	IGQfclHcHCvxCqPXY3UxUAzXsKJLEHzLD0/ExX6nPS/0/T62is1GCLLYSBiVo0cGnQ901G/ITue
	i8eRxTzAETc6OqPlWUKAWWutA0m9QEtTHEzUPUhW+DSivrT2NI25VdOsoxChHUyTv+plAJN4Xu
X-Received: by 2002:a05:620a:3915:b0:947:7f5e:2b64 with SMTP id af79cd13be357-9562b366658mr5343085685a.18.1798730442856;
        Thu, 31 Dec 2026 07:20:42 -0800 (PST)
X-Received: by 2002:a05:620a:3915:b0:947:7f5e:2b64 with SMTP id af79cd13be357-9562b366658mr5343075785a.18.1798730441973;
        Thu, 31 Dec 2026 07:20:41 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3cb86e62c4fsm22841631fa.36.2026.12.31.07.20.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 07:20:40 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 17:20:17 +0200
Subject: [PATCH v3 4/7] phy: qcom-usb-hsic: engage HSIC mode from
 phy_calibrate()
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
Message-Id: <20261231-msm8974-usb-hsic-v3-4-d48dbdedb45d@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3025;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=76Wad3evzQ/cpKnofDp+HvrxeO34iWBMIdKASCzVijc=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrNnK7Ysf7CpSV6WP3/O2f4G67Nrfnw7x5pJ9Io
 mEBG14o2CCJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazZyuwAKCRCLPIo+Aiko
 1TbmB/4kA8rufZunAnA7p3Wn+4d+hpkJbNo7vKYbbljot8+ry9nUCegda2L4ZCIVIAlmo0mqq4Z
 YDEAPzspmKfifNPU1hzlBrZfUTR7tQqLYI5F1KEioYZ2sqht1yirPAQHcsmMjjU4wyg2zBSIJgj
 +eS0Nkxc+6e0pBaIxXHUX3m8RqmoxN6t/3K+UCpA+qPPjANlcczh5u6jKuTM3CFOkkN8s0Pqa9u
 lCgSf4Ebr4ocxh7lpChWTilIG5cMQ+Ko2YKxbBGYNbGtFTQaHaDn/DqjRYs86V0H2VAUw6OYEFY
 VmEjtSjI8swnF4DMt2S6+/7F73Wp+HlYrwd8tKwcD02HylVQ
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: NPuJy5XhJllb6l4R8p51p7LZXWJZIQVv
X-Proofpoint-ORIG-GUID: NPuJy5XhJllb6l4R8p51p7LZXWJZIQVv
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDA2MSBTYWx0ZWRfX6KGEnz6Tx3/N
 D5bHgjDk8n7wjzXVuk6g1Wc0K++LUcD8oDR+/G6lj1KTSclP7mYRaNoJfcX18xix6vC3HzXSA5t
 IB/GaUeIW1bKFOmt859lXPXpzJbdCVk=
X-Authority-Analysis: v=2.4 cv=QanzLcbv c=1 sm=1 tr=0 ts=6b3672cc cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=0xrA-bSJ-g1zX4FYa4YA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDA2MSBTYWx0ZWRfX7Iiyy1BRs7ge
 J/HVgo8+qLtz48xu7yW/xnz171fAb3efA4iAUCUtkpelFXMp1+WUwGb7jY7m2xWmH/je+SjBVfy
 N3M818OR1/CT77iFU5/n+hKYOe00cyp2Fr/FOPq0VJ+5dILowjl+MIx0D3qqem9pZ96ScQEJ5Qd
 inyOTLusPtW+ALnWfOIWamct8iyd4HtuJwy5oTcrVduLejhFYPEvJqKjNQP7hbj2EGt+RWzrCR8
 y4xPdqtC29++FjHGgaq2VrOjkG4yljCg6k0C+ONHBy0L/CODoP5GYNjooiXrWdAFuBAPibSbd9X
 SHhOQCQPFNYtFOT2NTUR05AztHXgak7EDpuCWgRRA7XXJ7ESUVviS03j4oXMk1YPEZC2C2+K2ve
 xuh7GkifsHfy69kmpkFt2kGXYhsoPEtnAzwy9Jg2pGjywAB4fCCSaYEvv2amjee0nLu7/S0bAmX
 4EvVkLGGFYJAIvmM78g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_04,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 malwarescore=0 lowpriorityscore=0 impostorscore=0 suspectscore=0
 bulkscore=0 adultscore=0 clxscore=1015 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612310061

The PHY power-on sequence ends by engaging HSIC mode. With chipidea,
power-on runs before the host is started, and the HSIC connect of an
already-present device is latched at the moment HSIC mode is engaged:
performed before the host runs (and before an onboard hub is taken out
of reset), the connect is lost and the device is never seen. This is
why the APQ8074 dragonboard USB4604 hub never enumerated on mainline
while the vendor kernel - which performs the whole PHY sequence after
usb_add_hcd() - sees it on every boot.

Keep the calibration setup and the pad mux in power-on, and move the
HSIC mode enable (and the auto-resume disable) into the calibrate op,
which the chipidea host now invokes after the host is up and the
onboard device reset has been released.

Fixes: 605b8652f7f0 ("phy: Add support for Qualcomm's USB HSIC phy")
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-usb-hsic.c | 32 +++++++++++++++++++++-----------
 1 file changed, 21 insertions(+), 11 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-usb-hsic.c b/drivers/phy/qualcomm/phy-qcom-usb-hsic.c
index 46f3a64f728b..a5bb386b2103 100644
--- a/drivers/phy/qualcomm/phy-qcom-usb-hsic.c
+++ b/drivers/phy/qualcomm/phy-qcom-usb-hsic.c
@@ -63,17 +63,6 @@ static int qcom_usb_hsic_phy_power_on(struct phy *phy)
 	}
 
 	ret = pinctrl_select_state(uphy->pctl, pins_default);
-	if (ret)
-		goto err_ulpi;
-
-	 /* Enable HSIC mode in HSIC_CFG register */
-	ret = ulpi_write(ulpi, ULPI_SET(ULPI_HSIC_CFG), 0x01);
-	if (ret)
-		goto err_ulpi;
-
-	/* Disable auto-resume */
-	ret = ulpi_write(ulpi, ULPI_CLR(ULPI_IFC_CTRL),
-			 ULPI_IFC_CTRL_AUTORESUME);
 	if (ret)
 		goto err_ulpi;
 
@@ -85,6 +74,26 @@ static int qcom_usb_hsic_phy_power_on(struct phy *phy)
 	return ret;
 }
 
+static int qcom_usb_hsic_phy_calibrate(struct phy *phy)
+{
+	struct qcom_usb_hsic_phy *uphy = phy_get_drvdata(phy);
+	struct ulpi *ulpi = uphy->ulpi;
+	int ret;
+
+	/*
+	 * Engage HSIC mode only now, with the host running and the
+	 * downstream device out of reset: the connect is latched at this
+	 * point, and a hub that has already booted asserts it right away.
+	 */
+	ret = ulpi_write(ulpi, ULPI_SET(ULPI_HSIC_CFG), 0x01);
+	if (ret)
+		return ret;
+
+	/* Disable auto-resume */
+	return ulpi_write(ulpi, ULPI_CLR(ULPI_IFC_CTRL),
+			  ULPI_IFC_CTRL_AUTORESUME);
+}
+
 static int qcom_usb_hsic_phy_power_off(struct phy *phy)
 {
 	struct qcom_usb_hsic_phy *uphy = phy_get_drvdata(phy);
@@ -97,6 +106,7 @@ static int qcom_usb_hsic_phy_power_off(struct phy *phy)
 
 static const struct phy_ops qcom_usb_hsic_phy_ops = {
 	.power_on = qcom_usb_hsic_phy_power_on,
+	.calibrate = qcom_usb_hsic_phy_calibrate,
 	.power_off = qcom_usb_hsic_phy_power_off,
 	.owner = THIS_MODULE,
 };

-- 
2.47.3

