Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796826145;
	b=RTvo0d5TZOrDYmJdlE8tklAs8keE6yvt2BONszQ0DJGBhqJpMPH5/DsL0c/Tux2Yelzm
	 9L5+OfqSUsG9Jh+/rLbei4dQoIG7cHIWfNHknBAu0xCBj88vs5+urM/2Le4xPv3eT1TOi
	 nxdl9b/6DxIF4Wo9azVVpN3KGt729IuY4v/fAi8EzeOGuhpgHMKUOnmzfygsy16tj8hAJ
	 ZncL0aMhGHSdM0U3ygJC+aJDiWcP4sWqNdqu/ddPc8tuUtPEqmvsLSslaoTInbFbUVKwk
	 2qeJS4T6t4cLuiGyNb/jy61zSjEHeIFtUj6P+1wi6yJRtQSup+TD03iIcbNo/2WWW1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826145;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=1M/TgPOk59wdWd4fLDxJHnQSGv/znECAPKs+0RaWBEA=;
	b=nVu5T2K9eg+7Mggbow2MGFyfwtPlh76KwfFNkYPM7EtpwQp0FzDCEsLmGAGrMeRIG1gx
	 MuW7tyt6P+kEceyGA0HVmEUN8n/8paBv3wBhfWu1lUuiWJ8GwhCaJD9hiLsnuCrHEP+g7
	 ofNAp6HfBASAjbCZ+wFgjPbztM4wyCxSWpFfzaOFclSGwyRQyPjICUuiEJT5jbPALNOQ9
	 V7DfuHwSjEwxzW0/7fcn4h1tnJhOyYsQ0v8a1uZrVXxQgzRW/azaUsNuSmig09BBf9Aab
	 2qIAMILV5WQ92Sso/6v2FgWas+AzE3L03SQZUIKsJHRbDnQDdqj9t5P92KJAtKWlpSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=M4bGcbid;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dAvzxAfI;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E6BE606A336
	for <linux-usb@vger.kernel.org>; Wed,  9 Dec 2026 14:22:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E6BE606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=M4bGcbid;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dAvzxAfI
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASTEJ3665855
	for <linux-usb@vger.kernel.org>; Wed, 9 Dec 2026 14:22:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=1M/TgPOk59w
	dWd4fLDxJHnQSGv/znECAPKs+0RaWBEA=; b=M4bGcbidDFHDblJVDnf9V4usqrc
	ZhXVxMVqZ4XJQ6y+SPmzPBIaYBcosUlNqDzldAkE/tEDcoA67v4786WIDplS9weW
	hTi7n/ZcT7VO3N2iPTkmtZxlaJbHuDWSNYAcZKefgnYFAkSmjpwQXJMkYCna11kA
	x3A13oJVO/ulgoWQNFQ9X9C5S6XCJsn4/xWduTtfEfRLAD9GxPSDQPtmRw+AvL0d
	YWZX/dpGHzu4YbBrWw7W9zECHxOrTJ3UQ5xNF30NfxXIBJCAEXElROtFD8B/uNC0
	rS1GHSIh1jUrwyjTi2ddrHyNDBblePQHkJnYNEYAQ0QKYUMDzHy7e84cnNA==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jev9ab0pa-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Wed, 09 Dec 2026 14:22:24 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f14314e32eso7743095ad.1
        for <linux-usb@vger.kernel.org>; Wed, 09 Dec 2026 06:22:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796826143; x=1797430943; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1M/TgPOk59wdWd4fLDxJHnQSGv/znECAPKs+0RaWBEA=;
        b=dAvzxAfI33YkiNKd3CEsQOtKiNosek8HoNta1f/QD++F4AZgLbBNozSfJrDh87+gbV
         tSJADODrSxbUv5ANZi7bxziULCi4EDSSi+q8KBE+zrYPQc7/rjTqJ9kDClVdf+nnTg/Q
         I06d+1C3GvmfWeriRD9HcLs1DGiY+042JK6c8KLBKV6UWT6qpdVMoaQ2UpvA9RRhf+lW
         RWUgT7jfD8HXryMbWFbrmwxE7cJDrG1lp03SeHT9fLyE/ykOtXgdqAQGSLsjSqX9BdAc
         S3tuQYp5rCxX8H6xbqw24qaD+irqd3Lh7sAEltykAC4YF1z8snUN+fV0LxaTQM1K7OqF
         luqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796826143; x=1797430943;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1M/TgPOk59wdWd4fLDxJHnQSGv/znECAPKs+0RaWBEA=;
        b=HyDqa8lvDESulMwduKImUQsmXglfU9nMAvYK02uN8QvgZoVZNjR7WDh4QMvgM1ZbWG
         QEruCmYxIROd8+mIdRXGdkEnpZoIhP0cUdeCHJIR3g1Qgqq8ONBHfbcTKxNgPo4imkHM
         w6YQME2WdL376abskcEthwJbKHjD3zjULHmNhPmQsydbImVcUoMj9tsmkrKhMuSyLE4/
         VOQsDApU4PmO8V/m7qOrrCzhUTS+PyTkThiNiBm9YfbRBxGqeTt7YcIWTKtxSraKW2Ag
         SRxKQ7ckb+m9CAwDlxIV813llXfWIb8S//kF4RA7F0Fi52/O4Ils0ZQIMOw0d/JlljCH
         Wn9Q==
X-Gm-Message-State: AB4q+uHWzY3qnwzopG81z9aCbdbFKxMi18fYDOBKPkKYahO7yeifQJpk
	MfxfCiI0E97CwSBn6iWAyFYfGkJb8bXU6+l2rAvtt7pndUgFIWmWGN7OLnUjqNaGAzlC96ZWzfo
	9uN/0pELT+9KeP1uIdf3eygnHbmtCqHWjXtT5ih/IcOdzJsrwwAVZmA5YD241olQ=
X-Gm-Gg: AZFdTZdtuI0fAr5Pwqptgg5LCt984fbaDldKoQxLv2QYSn1O+o8HYxYOetgClPAG0fg
	9tKQLxZhWM+gwdwiZQ7dGF039TNX9FokXyj12eQkEG+UCZr6h4VnBU09ZqjkMACrT7ggFVDRzGu
	TCSRk9JdbXFtFPXj3KHoqA0XdlpF4bUe+ZI/Caau8zK6v7rcHq7YS7i9tzZmiba/v0JaeP9JUwP
	ffviU7E/FNqOryDilu57Pz+3B1EFlISYQIjZAcFw3dphMNsDBn6oD0vMoAlZGxpFoQg0vCkJZhg
	XtpCdSV6CjmRw4jb2znn6HcOzOIlmutZe9cspZecrWkJrksH473va58EIYI5r/xRVlo50ISLe9s
	JXRDkSpMyxzj9RSi52puotGeFH/4rYf+NmcYpbb6PwIXG/DWo+Bun3dU4904zksmSmBNRt46ZMy
	g1NGSKWw==
X-Received: by 2002:a17:902:cf03:b0:2ef:ed25:5150 with SMTP id d9443c01a7336-2f42c43e294mr35074915ad.26.1796826143174;
        Wed, 09 Dec 2026 06:22:23 -0800 (PST)
X-Received: by 2002:a17:902:cf03:b0:2ef:ed25:5150 with SMTP id d9443c01a7336-2f42c43e294mr35074465ad.26.1796826142729;
        Wed, 09 Dec 2026 06:22:22 -0800 (PST)
Received: from hu-faisalh-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b587dsm17421915ad.26.2026.12.09.06.22.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:22:22 -0800 (PST)
From: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
To: Thinh.Nguyen@synopsys.com, gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
        krishna.kurapati@oss.qualcomm.com, peter.chen@oss.qualcomm.com,
        krzysztof.kozlowski@oss.qualcomm.com, robh@kernel.org,
        conor+dt@kernel.org, krzk+dt@kernel.org, p.zabel@pengutronix.de,
        wesley.cheng@oss.qualcomm.com
Subject: [PATCH v6 5/7] usb: dwc3: qcom: Assert controller reset on remove and probe failure
Date: Wed,  9 Dec 2026 19:51:50 +0530
Message-Id: <20261209142152.3389756-6-faisal.hassan@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=aLVlOr9m c=1 sm=1 tr=0 ts=6b196420 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=SipdNjeEsZ0rhQ0KXr4A:9 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-ORIG-GUID: dpUO1QL4gGTObxhGW5FgcZ7vupBtaFCn
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NCBTYWx0ZWRfXx8+7zKzbjq5R
 IUz/651/j2/TUWWs7msY8flP20ocx/NcuYsXlDS6pote10mJyOnh4QoNdRAJxjbFnwj7/wNicUz
 hF22Bt0F1WSL1njI60zGUKhN5/Eat2wQ422iMT017jzzbLTI+4ZN7cCcsv4OfVmvOkBARDDYs3s
 9riEQ8uLoHkVKWywjMfs/t6uqQoyZy5/AcKM0Ay7slL0sqBN1yJSvV8ncoXpBWNZUeu5Jsekyju
 9jzpfOM59KG/fSAw8kzDmcVlu92cKjDKeoJ6nbHIoFCTLTV8qJ8txTE5PVTslUlUg1YqUmhKGvQ
 toD3gI/nNUpj0Tp/p8EBHGTBzZLFswuu9q7p+PFSQIcAVXFLmtuzkAoUGNoeYvNt+YawFBv+Hhn
 UbLbLuKRlz5oRPw+QoDGZVH9D7rVzIlza4U4PH4bwX4tHJMj/rpQ0HJCur5acyKSwZy73noETBX
 ktWKaL/TxIT5ECAs4IQ==
X-Proofpoint-GUID: dpUO1QL4gGTObxhGW5FgcZ7vupBtaFCn
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NCBTYWx0ZWRfX1oONmpPVuCz9
 GPopjPf8xQsGeYvbdprW+/j/W6Ixb1cL0SX09OPjOFsutGIqm7R23F2jSGnxKipLnNkFNxCNgHf
 djIRDasqlVOuCdiHyOFkfAi5Rx4Z/5U=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 clxscore=1015 impostorscore=0 phishscore=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090054

The controller is taken out of reset at probe, but nothing puts it back
into reset when the driver is removed or when probe fails after that
point. The controller is left running when its clocks are gated, and a
later bind starts from whatever state it was left in.

Assert the reset before disabling the clocks on remove and on the probe
error path, so the controller is held in reset while unused.

Co-developed-by: Shazad Hussain <shazad.hussain@oss.qualcomm.com>
Signed-off-by: Shazad Hussain <shazad.hussain@oss.qualcomm.com>
Co-developed-by: Sriram Dash <sriram.dash@oss.qualcomm.com>
Signed-off-by: Sriram Dash <sriram.dash@oss.qualcomm.com>
Signed-off-by: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
Reviewed-by: Peter Chen <peter.chen@oss.qualcomm.com>
---
 drivers/usb/dwc3/dwc3-qcom.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/usb/dwc3/dwc3-qcom.c b/drivers/usb/dwc3/dwc3-qcom.c
index f718460936ab..7ce007085e68 100644
--- a/drivers/usb/dwc3/dwc3-qcom.c
+++ b/drivers/usb/dwc3/dwc3-qcom.c
@@ -876,6 +876,7 @@ static int dwc3_qcom_probe(struct platform_device *pdev)
 remove_core:
 	dwc3_core_remove(&qcom->dwc);
 clk_disable:
+	reset_control_assert(qcom->resets);
 	clk_bulk_disable_unprepare(qcom->num_clocks, qcom->clks);
 
 	return ret;
@@ -890,6 +891,7 @@ static void dwc3_qcom_remove(struct platform_device *pdev)
 		return;
 
 	dwc3_core_remove(&qcom->dwc);
+	reset_control_assert(qcom->resets);
 	clk_bulk_disable_unprepare(qcom->num_clocks, qcom->clks);
 	dwc3_qcom_interconnect_exit(qcom);
 
-- 
2.34.1

