Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796701644;
	b=wdQf7eUQox2uONGwfMs5mO4R4G24FgS+UW38Dyiq3ZXYcyN4Qwao6n3d6U0EGhhsjxKY
	 leu2eHG891AZLfrVckJgPIqYIUFqW3oSyVamuP7cuaW2+nX3F0Sm/FvdnBmVbNFWTC98l
	 ML+1sbqEs3pnUVOTR4POepGMtibdPO1MKzBoYnUWJRD2hr2eKsEdJsvttayy7V8DPD+2B
	 bA/kYWGbp2ZrSwf/QOTcgru5HW7ZgboZ6oUnHOck+kXBDmgWJjQrLlLLWsIjxpXDjFVwJ
	 4J8V5ksvFOrVS3HTRVv2oJ3qkxjwZa0o5WfbUcUtYOzcNaPcvhG7O0x70tlOXWc4FPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796701644;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=K0CTVAF0eNs3XJu5aF0IjWPsl5YY81hTmKAwEZ0hXDU=;
	b=E4Szu3Wx739aqGGrv/+mJXq8JEtAcnAvK4rMLm44g48vLCUq6VaO8T+ItLJ/2TivqE45
	 1kJcjGb6TY7KijgvM4dB4x4diYlX3FNCdq4VKPUjeZvO6TDmlnyGfNLdeJOgij+54fRdv
	 xscpK5zbOy2uG3yp2ImOj1p4BMY/VtATe11n+LgPYVfXzIVnrWbGFvKJH06vNMlDZ6x33
	 lXk66cBSacTkcMP7cy0FdDl94Tv6wid1gDjo6OKjnjEJzL9wf06ZbW2HhZFrFOemHQ6nv
	 n+1eQrKD1uXl21p84n7/VN/smJ76g+a1b6+/MtEYwBwwsjs32zI39sL5h8Fvy+bBeRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OmbbOFrE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SnnU2FxS;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92A64606A32D
	for <linux-usb@vger.kernel.org>; Tue,  8 Dec 2026 03:47:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92A64606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OmbbOFrE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SnnU2FxS
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7NDTu41685083
	for <linux-usb@vger.kernel.org>; Tue, 8 Dec 2026 03:47:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	K0CTVAF0eNs3XJu5aF0IjWPsl5YY81hTmKAwEZ0hXDU=; b=OmbbOFrEGQcB19N7
	mQzcJt25/NUYDrRrwUROMn8O82yerD6z1bessthvGJrnykuhxA5bSfJjEdDldm1c
	Cb9zpTvlUvQA+3+qNNiJVd1dPocHUk8Y9Zz62FVKjEiG7M93eAULsm12FOf1bkXx
	gHJSWbL9ud6pkDbVSKgfh5FlxJYWfV3FZ3k+V6oUa5t0fuJFjpQMJdVqLd3zIfyt
	vRlJLkKCcq75SY7W3znYFFnD/KDEB0rMNS9HHOvzmxBT2dDNE4YPgvP4zA1TCgub
	qGGmW9ZcOWZguTTK0W/eVcholJJIxO5y8h3USVht+4DUnTvUOB1mPJtkY2CxEWkr
	zE78bQ==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdtqt43dd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Tue, 08 Dec 2026 03:47:22 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f08491d837so25959765ad.0
        for <linux-usb@vger.kernel.org>; Mon, 07 Dec 2026 19:47:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796701641; x=1797306441; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K0CTVAF0eNs3XJu5aF0IjWPsl5YY81hTmKAwEZ0hXDU=;
        b=SnnU2FxSpqz6Ej+m+NFQ2Fa4A6m4NQhEdRKgPXeXkQKSR3TEFt/zR4l+7pSny4pIK+
         O3paVblbuY5zkHZvrs7cvfBPhRV4k6bjBk4lwG9ld/mbUdrKRS58O6Icoke97bmZTl6a
         K0GGgXOTiyFJG5qamOestDzarFQ1C/9G30SmRbRmyyDVipw0aMEE30/pjAP88eGVfly/
         OyLvKzlfAHX5dxNhVws/GG3Sc8EUgPtC1KjgXTEL39vD/EA0Mzw029iyNk2E7hxQ5XqX
         yNUk26SUAD8dOpgdP0jp495rS14hknZWwPjFoIJAF8KdJTxWp+uKugl15VH2MlAjO2c5
         iIjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796701641; x=1797306441;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K0CTVAF0eNs3XJu5aF0IjWPsl5YY81hTmKAwEZ0hXDU=;
        b=N73e7YNjuHyTLFuxydo5RQ9JRt2yzgwMdLoo/KXYUsm+5C0AMN1h7CIji8DavVJAXi
         X0+CGU2Kxzc34CeH9YSLahMz632F+HG/iHGDYLY9LsP581lxO3QtOFzp+y8XeOLMDnCX
         N7wxaFGvLq+f/dcLlHB5VVHi+VkmQLsfp+BywKc/NOrGxZdEkqu/xNmR6C7+qyJLMftO
         fMPrbNXFFJK+nMyyDFx7c2wqVS0cpL1FZBCOISJ9psHaPS7pzFSqwumWIn0BBXleiUmo
         0RAqe1sb+mof47uc9/GmbjyoXjglJMdufcGazZbzb28IHtWIN24DK3HxLbPDmJz1IOFI
         13pg==
X-Forwarded-Encrypted: i=1; AL+hErGUMkQaokiJPmhblT9g1OGx1tsP76IOVuK6eh83FBsrvuRMMdblr2JQ1IWIfujKh/VYqJ97KXmz/9c=@vger.kernel.org
X-Gm-Message-State: AB4q+uFRP0IaCq4i+oJrwuPZYAUN5NhtXO7reltii+U5+LIkAZHX0xFa
	b6/FCGFv0QLEMKz1bDL6SqpZvwEaI/bvyydNbVkdAjAYUlcbeCX5RMEPsS9Z7EdtCRaFIP1k0Xe
	GVaHIZ2pjTJf2Np/fb0LLoruAENeC96pzbKpD8R6YZ5S4/5WRSCnsaRR+n3w5DSw=
X-Gm-Gg: AZFdTZf4IfkM4zHAaJ+afx3tfqIIfiPY/MXO/pMMRNXRDM233jIPsYfG1m8MLv/JThW
	1yFlq3BDin3sqtetMfSgpwQXMF9et7tT15ijSPY7Ky92l0H+mKvZ7kLRqBxe3RYfNsjeujSFW2r
	rJBW/XosXzf3ywiG5IXpKkc2YL8fHpdZGPJL0UgCj9rjsg1L8qaoBapl342z71UyR6ZTcV6VGUM
	J12AZFKsmfCabic9ojUw6TjNBG+tWckQVAXeyIhj1RYchLuv7rp4c1fN0DThCrzUEcEMAbfoZqy
	oBNdsuwSFwjvY4tIzm4KJwTQbRUxXhmNc1K25xpoKspZCu1HuHtCAb4Ajeq55H1v84TrmxL3AUO
	gMRZ59tNz2QVI8o7f312pA9rKGlxTjTze0L2BdALY6Wp8qbilcyi4hIhMSp8WZiuKZrTG2eOzeE
	0djsiI
X-Received: by 2002:a17:902:ec8f:b0:2f0:313b:3f99 with SMTP id d9443c01a7336-2f1ba1583dcmr117151285ad.46.1796701641456;
        Mon, 07 Dec 2026 19:47:21 -0800 (PST)
X-Received: by 2002:a17:902:ec8f:b0:2f0:313b:3f99 with SMTP id d9443c01a7336-2f1ba1583dcmr117150935ad.46.1796701640962;
        Mon, 07 Dec 2026 19:47:20 -0800 (PST)
Received: from hu-jkona-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b793f321sm58800275ad.46.2026.12.07.19.47.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 19:47:20 -0800 (PST)
From: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 09:16:00 +0530
Subject: [PATCH v2 9/9] PCI: qcom: Keep GDSC enabled during non-D3cold
 suspend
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
Message-Id: <20261208-usb-pcie-gdsc-suspend-v2-9-9d9ef2e48434@oss.qualcomm.com>
References: <20261208-usb-pcie-gdsc-suspend-v2-0-9d9ef2e48434@oss.qualcomm.com>
In-Reply-To: <20261208-usb-pcie-gdsc-suspend-v2-0-9d9ef2e48434@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Rob Herring <robh@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,
        Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-usb@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-pci@vger.kernel.org,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Ulf Hansson <ulfh@kernel.org>
X-Mailer: b4 0.14.2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAxNCBTYWx0ZWRfX++WUUWJfveVx
 OgNdc0YEPmtHNDYsb5V4MutLuFcV59kzYBYtdYHkyvRtr5VpR3ZOepBbo+8fX6+hKQWUiD7sO6E
 r0p0WB9W3a7Y6/agHljKW0YsW86HYv8=
X-Proofpoint-GUID: vmvGXddVvQdQgqtAw66CGJR7LClcTZ2S
X-Proofpoint-ORIG-GUID: vmvGXddVvQdQgqtAw66CGJR7LClcTZ2S
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAxNCBTYWx0ZWRfX6SWBdug2ZCba
 Yvb2GqrgnWU8PMaJVCzT5EV1HLl2W2eprx3ZmsYozKYpbJahUQ+qTuJnd2+0zGWIE/S3BJURBma
 50OhzHqw0ErkcGYFE/r5AjQEQXoKCXs6lxmz4bzqnWx1ePV7iKznnv0VbAasOr74RM8KMVy35C3
 QHZi/sXjW+Naq3GXz2VtdjVGSXIl96wjfP2UcSmHqvRm1FbUGntoDuwmIZki3LQoSuFXzV/Rf10
 QJD2v3vRfN1gc6WbQSYjSiGtJsEiEqm7ijlzRNC4lm0rLNpt/9NxJMa6ts59hKt8DcWeTcAZn3v
 ixHBFEnzKYLTvpiZME9lWIUEE4C1IrRQngA0ry/FX/uNbcYgiUdPpao+aj+ykjaAYyvorI4huKE
 BLqmhUwtthGGF4FP9VnNSfX2OMEqfRcTFT2/lvsP3MIZWDtdgrpWA7hCWasnOvP/vhdsa1QpTAI
 57NX1gFgcHFvzIGRSfg==
X-Authority-Analysis: v=2.4 cv=OdoNnRTY c=1 sm=1 tr=0 ts=6b177dca cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=qWrkvF7FP1bAQ4F7tlgA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 phishscore=0 lowpriorityscore=0 suspectscore=0 clxscore=1015
 spamscore=0 priorityscore=1501 bulkscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080014

From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>

The PCIe controller powers down the link during D3cold suspend but the
GDSC is required to be kept ON for non-D3 cold usecases.

Set the GDSC hwmode to true for non-D3cold suspend paths to keep the
GDSC ON during suspend since the link remains operational and the
controller resources are still required and set it to false for the D3cold
link shutdown sequence to disable the GDSC.

Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Reviewed-by: Ulf Hansson <ulfh@kernel.org>
Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
---
 drivers/pci/controller/dwc/pcie-qcom.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/pci/controller/dwc/pcie-qcom.c b/drivers/pci/controller/dwc/pcie-qcom.c
index a890acd3ddb19cca47d2233d5be24db7adf69572..8fba93c91ba6559a9a6c80a8adada749c23730d4 100644
--- a/drivers/pci/controller/dwc/pcie-qcom.c
+++ b/drivers/pci/controller/dwc/pcie-qcom.c
@@ -26,6 +26,7 @@
 #include <linux/pci.h>
 #include <linux/pci-ecam.h>
 #include <linux/pci-pwrctrl.h>
+#include <linux/pm_domain.h>
 #include <linux/pm_opp.h>
 #include <linux/pm_runtime.h>
 #include <linux/platform_device.h>
@@ -2527,7 +2528,12 @@ static int qcom_pcie_suspend_noirq(struct device *dev)
 
 		if (pcie->use_pm_opp)
 			dev_pm_opp_set_opp(pcie->pci->dev, NULL);
+
+		dev_pm_genpd_set_hwmode(dev, false);
 	} else {
+		/* Keep the GDSC ON in non-D3 cold usecase. */
+		dev_pm_genpd_set_hwmode(dev, true);
+
 		/*
 		 * Set minimum bandwidth required to keep data path
 		 * functional during suspend.

-- 
2.56.1

