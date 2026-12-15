Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797360718;
	b=x3wQ18BrHoekT6rr0C0SymVLotV8hD726bWRO+trYoBj0nwt+hZLUhlnpeVDOtQsfHmT
	 /HefVIMbq3tM20WFMloWwCdxMq02gzSSref8izy8/ZdJecmFFIMbyemUoJadDIkmWYb73
	 qz0Ig8xQpN3o7nfliRQDFkAPH/QD1FxiM0PWOmKnxZCLC6nCwt1zQo2Nh4rjnznfACY4M
	 24iwWw+WuxLlP/QOBDcg/4soeqMxu7IpywYXCgV7twcuq5HoevDroeymwhQICJ2wwTZQX
	 qaqLjHwAHrtVpd6dlA1z/84CGwy6HFME7eOCggr616OJe0me1cGYN8EWicBAKdycsOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797360718;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Rko58sRyorN4CmhomKj31jGT6FNAri4To+KrofFV4eY=;
	b=lee8YhduRPiJ7m/jdtbNyYbMhPlsnd2V+nsU0PYbS3gm5tNT7NgNctITt92do2pZqnHo
	 uZSIE5JCLTRhiqAOTFGXIVwrVCDkNDPG/nzD/6oTGHDDKnDbGbI08ZfZLSB9e47ifSJKk
	 eIId4djzN8i1+5P5nqkKY0I64RcatW9yBNvNK9LcEobnTTWDNpk6wAq8jt8KLzCezGbZi
	 Q/1X8t0053X3v/1zgUKT54vCzJsArEdjt0UbX14zfcl8mSIShy8OtKzvFQt589OgpLH78
	 HVvDw97CJfLz8ICtC3QQoxUOibELye3EOa5OXzzYNC0bJJ/ftH2xVTOdfhlCrFymYYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NMlFHow4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bTrJg+Nh;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADABF606A326
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 18:51:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADABF606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NMlFHow4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bTrJg+Nh
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFGwOw84031859
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 18:51:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Rko58sRyorN4CmhomKj31jGT6FNAri4To+KrofFV4eY=; b=NMlFHow4k6c7OYlE
	uAwaClWIVNfsCvl8Y+AqXGrPZZdeDWdujXz7d6q/lCPjxf3/GdPFBJ84t4omeh7A
	RiVDol34H7eeh2Ju3y71PsXDU1bSfL/6a4CdmcOWGYGIuWX4ZxsKZN2z0Dz1ZMfc
	hHZQGpUiampqnVv0jdyldJzgfTuPCsXHbHL5YM5wJn9HdNmAKmbXhqxdT2bpPRMk
	3wBBbK45LogFRmhIC3v00hIfAV1rYSX6BxBXR1vnnJSn362GTZxXdlrlZ5IYaLsC
	emh5Q3yfNsh3JWe+tDgjBbyqVJcLDv5oFBDDkRL8oV0/TMHDEnRUF+RTDokEUvlX
	Jtehyw==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjvjac0ck-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 18:51:57 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55bb7f70b06so21935501cf.0
        for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 10:51:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797360716; x=1797965516; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Rko58sRyorN4CmhomKj31jGT6FNAri4To+KrofFV4eY=;
        b=bTrJg+NhCENx0/PIXPCRlAk+9pkCkeUDixgvSvH4JFovqpLgreO3ORBvw/8OKNYx0y
         svAztqRCc4bf/IzcXrFIDx058ZW74Yg3090Cmodd92GQVe0YgEg/yuBeGKoXL5sqSgR0
         erjp3Gku5pztFRLYX02zWP1/RKT9t3fLX4e9t39pLKiGUuekJJf8mKWFnAFR0mYoCfdK
         MBW/Dhj0mS+5dLVMpbyRofsChVwJ1zrG9vDdUH6xNLqduEzSeo41YfoTa/v1Rp9k9oGn
         VqdZegAdu7DeVuAMaZsdbcueKyYeFsoPMK2WCggOrC1dCXBZjh9VriigL4KBi73mFdH6
         qn2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797360716; x=1797965516;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Rko58sRyorN4CmhomKj31jGT6FNAri4To+KrofFV4eY=;
        b=jKSmQ9z1+Q3YD1txPE5RHECaDEgJnQ5ER6V/vj1Yt9TZ8kVHd27OZGdfECiJjPx9iq
         7vxqL/ewnzkKgtgaaDMbjidFDdM67AscTmXxVOR6DfgV/v7F7w9pxtUv5D30QM4+A/ml
         w6M/YgzltWqDT49Q2XGFq0Cc9KW2hFOg4DdG61WcJNSZCbq2eoG8ISsLfk1zxJyCIn35
         /XIoWvnxy7uaCHuMegaWXB0gz/ZP8bcWD0FgtmpLgODCwJprLkXfku/rp3FwuDwPLCvB
         xpXMLmw74hzNIj2Mx+ZnGa5NuMwMfAKvsTI42IAMhaYgo80My+pK/M0Ls6f/WgfhrWZr
         4lgA==
X-Forwarded-Encrypted: i=1; AL+hErGb4Kl2ZREujQFou7iy4XT4GteyXTUs8nUz+8XPQXaxe8wtMOCoVEQNg5nn1Iu7UZiP1prE13llBP4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEOIOcaocVmzLvyADeEs20cWgde0NriVySOBSl2HoBvgDn+wBrz
	KUQPU0WoSM0h9uCsE9BknNfwSltTTj6W4MB0piM5YhBT2pJwewX683zUEoaE20UUWNgNHalDhRn
	prG46gz6/4Ubrrc7P4TGPkrXj9AdV471LbJ0v1YzsMsjrJ06Fmd5VY3uwS+pN9QRXiaKVTqs=
X-Gm-Gg: AZFdTZfkX+QubwwReXMSh9FDoeEFscG2O+OmyBcA3qdmOtoyWkTKMbxkk3B/Nh4DJiU
	9SLIWy770b1lH5JNwoMbMmFWgVAf7groitpcdU2n76EUM5GTKF38VggS58NqE5xGRU6qqM4zy03
	P6DzNbc0sD4nzuYzGh/M/b9UWfSp4NKXnqVL6yfI2qINhUoBsqz1m+2Hrrk14/Stgcj4Z0i1cCh
	Phgb1jr8EVRl8h7q3Jf+JKHSBPevVhBW7eQsKzjHJt/Fyn9lnQLvSM9hI2JwioT6+vZ4x+7Xcup
	15ZPbnHWnJ7HTF7G9OvlLJ8LzNGKY60H1YbWxUxKmtW+BmGlnCC6zjUd58njysU3qsi/UCfEZfw
	lD4y/u4F9AvrFVOp9vV0CINHNYWT6tu4kSYbP2y15ZOmpkPnlER+MBsXMq7AaaxxmggtOrWlUsf
	OvUq/KZN9P4F4jaYarL7JzmXxcPi218DUk/dY71L01e9CBwIO01WouBOOxdUErbd5ye8YGnkoT
X-Received: by 2002:a05:622a:58d:b0:55f:5a25:9efd with SMTP id d75a77b69052e-560300556f9mr55329691cf.33.1797360715764;
        Tue, 15 Dec 2026 10:51:55 -0800 (PST)
X-Received: by 2002:a05:622a:58d:b0:55f:5a25:9efd with SMTP id d75a77b69052e-560300556f9mr55329451cf.33.1797360715338;
        Tue, 15 Dec 2026 10:51:55 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54046a6c0sm647788e87.81.2026.12.15.10.51.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:51:53 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 20:51:42 +0200
Subject: [PATCH v2 5/8] phy: qcom-usb-hsic: engage HSIC mode from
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
Message-Id: <20261215-msm8974-usb-hsic-v2-5-f0ecf46d43bb@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2955;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=/Ds3uvu3X/CHTOTDZXTDjS1VxjcFEdBO3jNb8dcVQqM=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIYw9h9KwYZ5Vi2G4EqdAmFHkz+NB8DMMcF1dS
 WRwjbHlgQOJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayGMPQAKCRCLPIo+Aiko
 1d2/B/0YWg2L1F14Z5MXZ+w3BKEh5xJKjZNOgKDt9I6vUZnaBbR1osnH9Z4W/yTCmU3N4eNEdX3
 +i+CW4OdbxDcytLFFuTEG60C71u4abFLIsqEUM3VWguEQ1QToqMcECUxK7nTb5fMLtbZ/WGzK4y
 rHTNU93nilsBsMVIG3l4q+wLa2zxoZbvVWCXj1y7tW0p9cb1DlPDVqV7hGIo/npse2RQGT1TQes
 SL1Ef/t7GD67Ms4u7xykof/MAeS9k9o7NiaI/Q37SxLVnBg3WZtCSNBHyqXTi6OjHHjbI8dyCNj
 k0frPxpCCyImZyYpHwWMCfX5573IbU/Y0yhit4+GVFkuQbfI
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA3NSBTYWx0ZWRfX8iS1t+HJffQJ
 4eqpwoPPx8Tv/kNgSW2TVLyyKBIe1Et5ndd9xh4K1G8DRQqdyuOIvTHoweukFcrsulvAOhwSJh7
 N5UVJXWhmR58cUtPxciLzsBsGt/WZpM=
X-Authority-Analysis: v=2.4 cv=ba/+w+PB c=1 sm=1 tr=0 ts=6b218c4d cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=0xrA-bSJ-g1zX4FYa4YA:9 a=QEXdDO2ut3YA:10 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-ORIG-GUID: TshQ675382ztb1CeuL3rNxzb5T4sbT9A
X-Proofpoint-GUID: TshQ675382ztb1CeuL3rNxzb5T4sbT9A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA3NSBTYWx0ZWRfX1zqx3GahpCHR
 CZrJX1qbicXfCjMaDRxCtM9ChiUYXIjp46SICbV1N1Ub22PsVydI6wzE69IUMhFe8Sqx3+VV3MD
 Erduio2+6mtnhNIGPJ3XaumB7G1oSKBTTcMp2WMPFcZfE10NIfrOOas0NzBx8eDle5Sky57MsPw
 DWVbldjQwqfoNpE2deCdSMQPPvUY5cTQfYDMM3wktvvOLYndCE1eiiibdFaM40VUvelxSnWcdJP
 6bdlXLAZnOj5+41qHR7R4J/bIWaXuImMir2EjyWgIr0o/F2Oesjbi4t2OMA+7LlNCzZ0e4OYOvm
 unosYXSEYVIfmakKp3MR8pzX4OLqEMlgmabChyJJMbmNAkpA7e/xv7e+kPgg7w6n/4KldraQbkR
 WRvSdIrrwRUBXNlC9h80oP6MSxPw02csxH7clYdY+HExgkd8/nRJjCngcfBv2UHcQ657217g7az
 a/c4KJ18Jj2g+nRb5lw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 lowpriorityscore=0 phishscore=0 malwarescore=0
 priorityscore=1501 suspectscore=0 bulkscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150075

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

