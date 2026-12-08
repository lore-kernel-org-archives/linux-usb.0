Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796701619;
	b=UDw1lz8UP1WI4FfQm+A1hEiFxxkhsMjxoKDg5hGmTuEMzQb74xPekI/UNMFQaDHJ8xTL
	 E6aCForxd94BUcWDNfm9La9pEP6shMqMr/4LJlkEOnpBC2o3bDM/OnxNxzKpUVLTp00qN
	 xGJBweSwyGiaCaBYz41cx78YadifW1J3+xpDzbv/MR7xrgcKz4k3p03+gUKzuRlWieFLd
	 oWkMnycXtUHjZfrXxdpd/X3jA+hQrSE7OOtEA3EAU7Buwy+MnMCZhgaI84ZkfDUP2jSxh
	 vyEGZnOtybUi+KQyboH8t6nVXpVKDzmvy2zn6Mbi1OTX6L7NHxu2GrKNSRAEP2NUuEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796701619;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=0/+Wa1AE3FkjzKzsjfEGbCUZuGkJ4th30CL06wkLeRI=;
	b=yBky8BRkUPnDCOzKiJKUkcYXw1FYPHohykaZIWoOlmBrfQOvgurlSmBy6fZ4kkVY8HoP
	 x4Pjym9uG9Cw2FN95lXwwCEhXhWf3Edvto9bg/sgC8wZmXO2JsWve/BPRi2qqpAP3Z572
	 nhetabhpP0SUCrARj3QE+q8xabuogILjGMo4/7CQLRxjdfFaoO7yCnLxZz6wXbY4x5un2
	 h6E3BB1JmA5yXSc8eRiAS340KyeExtybHcNOchFFdZXa2zbpH+rwJxUgoxEZV1iU/en7T
	 2Lk+r/ofQXnNfcPrPftg+g5J2xFTFOLJL40bx2CSgrvDTVvkWY/DpT02PWeXNXNsF1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EvBDKRHH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Jd5U+rgF;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F387E606A32D
	for <linux-usb@vger.kernel.org>; Tue,  8 Dec 2026 03:46:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F387E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EvBDKRHH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Jd5U+rgF
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7NDN011299621
	for <linux-usb@vger.kernel.org>; Tue, 8 Dec 2026 03:46:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0/+Wa1AE3FkjzKzsjfEGbCUZuGkJ4th30CL06wkLeRI=; b=EvBDKRHHV3mnXC4w
	VOso4AUUpKlnsn/KixPK+1uiDw2XKhI/Ja+TE2ccC0Oo7jWsU8JMkedBB7fUDApl
	Kc9Vwl/1HIV5DPSV8OFTmEuOMpCb91a9ySx+IfZ9dvcTHyAPqo0i6BTwdHD2ePrU
	3/3l8phBMFq40ku/NZC878SoNTmGxfQXsV7eJVN0lCgBG5es9pIbZthIXavMQ3Z5
	LleWyvDCDBSVbFi/mxXx/ECkERvO4IZKQiVJJVPPYd/HXW1hMc5BWQlHKpNmrdqm
	+HR4O1vamH9cu4NKFVa11hVOUx62dtYWFZFC2oneSQf2Auloifri2usLSXkuAS61
	vUVD+A==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jduewbtqr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Tue, 08 Dec 2026 03:46:58 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2edd25534afso3685665ad.2
        for <linux-usb@vger.kernel.org>; Mon, 07 Dec 2026 19:46:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796701618; x=1797306418; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0/+Wa1AE3FkjzKzsjfEGbCUZuGkJ4th30CL06wkLeRI=;
        b=Jd5U+rgFx09hj0Zs4TcMSkrCZ2SBhP6MNljB5eTzTqDO8K2HjvFjDlewf/z+/aEZwY
         I171p/VRCRHyQCXE5a6GbIuBXnlZF2NVjvoSuZAjFoHk9SooxxXt2qGCdx38krBHxz2u
         AdeuVShjPIhiScdHUkUOJoDx40z05GlLsc0Bf7w9kC+LJ92L6vl7A3z5jY+e5n42fRby
         jowKwLXCOh0xN9A/g3Mg8cbur6YMZxyprsuXxt00gAA6E3wXLTgy5pKOeTsinoNV5lNM
         mitVgoDLh9rfQUMpNl+didtBbedYdbHYtvMXKGFHzpLIYfCdsRAgaJlT5bAyw9vQca4q
         moUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796701618; x=1797306418;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0/+Wa1AE3FkjzKzsjfEGbCUZuGkJ4th30CL06wkLeRI=;
        b=SHjlsb63MFOheuIl+BX2SztKDyvUSADlygF/TvubQjsVUwCJEPZTcv0qEPRjfZgdpk
         4LDcytl1MpVJITsqs5BhkUWZc6rXmPv67NDei1U3GCj4NNucYeIokcomO8nCkQmB5Jm3
         xBCjIdT7eJq9MzNpaWk+8pde7LDos1pyTlJiBinFHpPhJ5EK/vAz7xPS7TEC1U2vfdEq
         yCb5rPvWpfcsMZTNkYVPtUwxZKT71sAqLNdtU3WE4XiuX0mSF0mFx7J01c6jNvXp+ds1
         T9hdXbVZKQ3CQ0/K6jWpRO7p2iXY+cgC4qQSCgwyoepMZZJZyb5HT9J99hWd4may5k5U
         LNnw==
X-Forwarded-Encrypted: i=1; AL+hErG0U4NPKGmO+CL1C10Nh/ySABb3vw7xv3h7/fQuF7HhOX8AbQarCPBv3Igvg20B9xkS0VxFZCJ7q3E=@vger.kernel.org
X-Gm-Message-State: AB4q+uEkbqAFrmUI9N50EXAAMgiBF4hd+yKxWpKzbRKD/8D/hCsiw/uZ
	i7HuLvy3JhGowUs0iisaf3ltZcUv6Fsgz5HITjtbunm/i4GucxRaTL84tgljkpNbRneZF84p9Ym
	FnuPK+y2PTij2+ADkqrjT/h1RiXCavJ4OstUUddRoKjnjcrsLqWLFXkg6LAttFpA=
X-Gm-Gg: AZFdTZdK4Tg2KlNltPT6pnF4E7EaMfaJtUwn8Ihyx7tjqhaXO4jJ014qEeL/SFaseZE
	xp9JsLhTCp54Xa8GX9osANLVZCrcrsszSUPIe/N/qkUVKVEoOXHO1xRHfuyI/6YGYE9Ect/YkRx
	vUCUqLcQqxUv9P5oJ04WM870wKuU+vxTbb/YN2BXQk9i3tYW3hBN00fnnNxizmlvmJe7Vng3p8q
	PoBifEedG0qU7gQv8zYQQC8yYqkEAD32RhvZunl5neHWWRkUQip5wINX2nHSqq5YSx4ENJ2+ikg
	DhQqa2zISe9lNSFvQbqBImSba1AyiIs1GfV1jFEPALYI3e5ytEspmf7A/7ryMWrdz6nY+Ly1ymD
	mknvAeJ25PCmdbpvFqmwT3oLFt49LTdOYkUoFRfmzcQVE0Xo1rHbb53LukQ5Y95EtnmxD/5N3/R
	Q0XrLK
X-Received: by 2002:a17:902:ce07:b0:2ed:e22b:77a2 with SMTP id d9443c01a7336-2f1ba225c8cmr113468955ad.55.1796701617591;
        Mon, 07 Dec 2026 19:46:57 -0800 (PST)
X-Received: by 2002:a17:902:ce07:b0:2ed:e22b:77a2 with SMTP id d9443c01a7336-2f1ba225c8cmr113468645ad.55.1796701617122;
        Mon, 07 Dec 2026 19:46:57 -0800 (PST)
Received: from hu-jkona-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b793f321sm58800275ad.46.2026.12.07.19.46.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 19:46:56 -0800 (PST)
From: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 09:15:57 +0530
Subject: [PATCH v2 6/9] usb: dwc3: qcom: Add support to keep GDSC On during
 host mode bus suspend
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
Message-Id: <20261208-usb-pcie-gdsc-suspend-v2-6-9d9ef2e48434@oss.qualcomm.com>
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
        Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>,
        Prashanth K <prashanth.k@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAxNCBTYWx0ZWRfX9guX/i1XtwHo
 lIcL7fbCnKNTMq99IJyO6u8LqpUgOfywHNXO/zeakFw8LzTDcSG8iTyxx/3FldRKwsTnia0yy3T
 PJ1XcHAgFFeLbejxHwiGuHABJUnTgkHFcBkpMb5eT1majteGv+MHeYLAvKrUV6y/5O7XbGSy37A
 Ykf/nuzI/KN1qq7/J9N9lPvlfRIc/QN7nJhSdQ7b5hyXOUarsdPHUbu3ugN8uac9iJ4xRRw7Ao0
 Om6hjyPSHVgSM8/ymr8ViNaMuyrb8eFwbZuokb7jAHxNgGa4p6/A0FGpI+3wXjn/+zlyXTcCzox
 qgmyVeJiuvkAssVZrs67vspZVJBnqQcz2Mwik7CM1LlfhlNPybK506PgWT6Jiyiho0BGQ4bzijI
 uRb+zLoLh/DqNMl1OvWQkVuegAFRsHYOBwfFhfhoFoxAd1o7bnaas+Aa+CoI4HAvsI/fimprVnJ
 aDyCib37QmYgQgwOXbA==
X-Proofpoint-ORIG-GUID: O1dg96a8JbRZKsV1isYWW_2wtgMaIUqd
X-Proofpoint-GUID: O1dg96a8JbRZKsV1isYWW_2wtgMaIUqd
X-Authority-Analysis: v=2.4 cv=EYhd0/mC c=1 sm=1 tr=0 ts=6b177db2 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=g78jQFkTSXp5-VZghQ0A:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAxNCBTYWx0ZWRfX/lVGp086pavr
 4dxSSCQ7EcTa8fHG2CDUL/djMcFM2aZCOBNUEi9CVGrOgh8K3dJWfT9lHxrT9AVeG8nBKPvfrBT
 X8KcdK9bASpTYJUUCYmAmEhQj0P7+RQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 priorityscore=1501 adultscore=0 impostorscore=0
 bulkscore=0 phishscore=0 malwarescore=0 clxscore=1015 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080014

From: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>

When we perform suspend in host mode, there is a xHCI crash seen on
resume. During bus suspend use case if the device is wakeup capable,
the GDSC needs to be kept ON to retain memory and avoid SMMU faults.
Set GDSCs hwmode to true to keep the GDSC ON during suspend. And set
it to false to ensure GDSC is turned OFF during cable disconnect or
non-wakeup scenarios.

Co-developed-by: Prashanth K <prashanth.k@oss.qualcomm.com>
Signed-off-by: Prashanth K <prashanth.k@oss.qualcomm.com>
Signed-off-by: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
---
 drivers/usb/dwc3/dwc3-qcom.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/usb/dwc3/dwc3-qcom.c b/drivers/usb/dwc3/dwc3-qcom.c
index 850e377aaab6bca8f411f0bbb6f8dda5de8baffc..0b514a6b2869150807ffad28ef4c04da42bb4067 100644
--- a/drivers/usb/dwc3/dwc3-qcom.c
+++ b/drivers/usb/dwc3/dwc3-qcom.c
@@ -13,6 +13,7 @@
 #include <linux/kernel.h>
 #include <linux/interconnect.h>
 #include <linux/platform_device.h>
+#include <linux/pm_domain.h>
 #include <linux/phy/phy.h>
 #include <linux/usb/of.h>
 #include <linux/reset.h>
@@ -410,6 +411,7 @@ static int dwc3_qcom_suspend(struct dwc3_qcom *qcom, pm_message_t msg)
 		for (i = 0; i < qcom->num_ports; i++)
 			qcom->ports[i].usb2_speed = dwc3_qcom_read_usb2_speed(qcom, i);
 		dwc3_qcom_enable_interrupts(qcom);
+		dev_pm_genpd_set_hwmode(qcom->dev, true);
 	}
 
 	qcom->is_suspended = true;
@@ -426,6 +428,8 @@ static int dwc3_qcom_resume(struct dwc3_qcom *qcom, pm_message_t msg)
 	if (!qcom->is_suspended)
 		return 0;
 
+	dev_pm_genpd_set_hwmode(qcom->dev, false);
+
 	if (dwc3_qcom_is_host(qcom) && wakeup)
 		dwc3_qcom_disable_interrupts(qcom);
 

-- 
2.56.1

