Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796701596;
	b=eGlqkMkhPwb4ZQL8xnm4CvcoQCPdpAFIqZuZRQXFdzl2LqD44oJFdBUHR3lx+d8Jriai
	 HTdtWUIqn6Qw1Cz87kIrkeMm9DEk9SCAqz4dy5r6Ff518fMViJNCLcATBjHwYSfV78GYV
	 C5ycOFiPOjl/7pjKuSCXE8kmza05AUTEc7+LmSpiVyzlVybNjBoF5zzKNeyiX8D5Hf1La
	 y6olbP4AAWkAsj1nwXAsAIwBsiUECpsx1CHGoKODSEn7f7x+KuBuIHC315c1rDJiS4hNy
	 QWp1jydyDE3gzytMO/O7FPuIlYpw0euFYdBxIwZggc5DacnruF4oZHZ+Fw10jnQ5fLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796701596;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=U76o2UQy3uK4+RAwPLj9SJkBd1wP5GpTKJyOn4qBgtw=;
	b=tpBo4NWVZd55QrbHrx7+DfRio+iIGWG0BFlDYfeF6A19GtGbCtAgRWqpX4N8zI/ji9bO
	 wNieXMISLneeoZ9gNQLIZcx8IsRKMNEO/bM4YrePBnfh/bQ8PoVx8YxHomlrz0OXtjk2s
	 qnSn2AZ+ZNLirhq65qcnuafCqlEwu1du/kLQWZNK1rhT/JcycK3TF8R51tr0ckURlIzLh
	 j4gWL3oam5koP86jJEGIPADrdIX163Dkw9uBFkSSO9s8fPxqTzdBWUpGIjG2GO6nfnlz2
	 UoMv1+03P1e5rgoj/uReMSe+6cApAgDdDICe2q96BWnuP22B/2TtroZCd0HtiHaN7xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WC9VPHHl;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HaFMv4EQ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 174C6606A333
	for <linux-usb@vger.kernel.org>; Tue,  8 Dec 2026 03:46:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 174C6606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WC9VPHHl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HaFMv4EQ
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7NDSdq344763
	for <linux-usb@vger.kernel.org>; Tue, 8 Dec 2026 03:46:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	U76o2UQy3uK4+RAwPLj9SJkBd1wP5GpTKJyOn4qBgtw=; b=WC9VPHHlXfrCBT/4
	if3vyQVoHKFA3Tcun4J+VPIKr5KLUNtwenHvLMsQIvrh5ex4kuU5S4KIouCxL87e
	dzVVbzF+dSTsOgdVWelsYVaMjIXlDAk4Cjsz272+q9+T+99rdz7lHNNvNBBL1oOv
	eJGZ50NwQsnMXy97vkFWBjQ5okaQ4x4FUBQUc8S55a0OwGTPnP+8g9g15fkKTFK4
	ekBl6JT85NcqQYM8g4LzXfgaPuqc4wOhIr9f+UjXTkIYMa0eif0ucRFNQVkI3jLd
	ySWuGK8NuwdY3Os/tgKehjGmBSw47YitMagZqgpI7kVKHz+mr0ottaStKtvfE0HP
	j1RmTg==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jduf43s3u-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Tue, 08 Dec 2026 03:46:35 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f20dc236b7so22269525ad.1
        for <linux-usb@vger.kernel.org>; Mon, 07 Dec 2026 19:46:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796701594; x=1797306394; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U76o2UQy3uK4+RAwPLj9SJkBd1wP5GpTKJyOn4qBgtw=;
        b=HaFMv4EQbLJ1dICD9SPFXoNMqYsBtq4J2zxvOIbpX343WFqm7TNNes852Is4RTMF7H
         L6huBE/pW5eojsMKhuvBfHkx8S05FDuMl226SgmJUQMI4y78h2Lni4GyMs9IGcqff4ol
         NaSZQvU8Sbpiy4yHfyqZxF7N8GahSkbma+dhGAs3n9wY21XmXtW3FYqvzT9z7SaKwNz2
         94jArp/27Oa3NPkfTqF+MNO4sUb7fhlhixhln0HFBrnQQch0/ExmAOOHPoempwBiXvKo
         zInmcNH5EAlXQ69lJIg4LmIAEokavPkTKF9Dz8aIa6uAzybl+tBDWjhwTopbRrUrAa+0
         uMLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796701594; x=1797306394;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U76o2UQy3uK4+RAwPLj9SJkBd1wP5GpTKJyOn4qBgtw=;
        b=fUM2qrSZ881r2oTIa+nCWTCD0HBwnTgMsG3SPPrua2I5qngapzLRDq5+pvDzGnYShW
         vTmdbGQowFDqZ5wcT3DkJOSAhKV+j8uQdsZgYAemxCjEsxBwBCRS0gzeB/Y4aJb+S3A6
         hBNQfqnHVPu5u0qlrn5/lrKsIm0fzjGC0OkfRbDtzyEJZL1FGZuIfoiAnzkpyxL4WfZy
         TTppp9V60dCTaQHylTm2iaFwIoDcuRKzcrv6vZmERvj6q99COQWewDwvCAhWmLYKXJxp
         af4xoLM1EFDmUf0K8+suHawYHjN+EaGljABFkwbQ5JjQAu0676fjprg/zR8kc0rASiNW
         B7Qw==
X-Forwarded-Encrypted: i=1; AL+hErF5EhLn+V05Hc3RlbNj9RyOmd4rf2wFFAwirAloldH5B8X9pFsg+t/3n0Xv9Lm6d+GYMsS66xzOttU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFg23A3cJxUK/UVANzvm5OOh/gwrxdSjs7xk840tgKBab4CTDu9
	iyUziGttJVaXJZpIfiG2Tmsasn4+0aIAlt1Ujs8C96rv8sLOdF30C9D9F1qSbYd2DmEWXmg5Xuu
	9j2hE093s3Sap9MeWxhwj2OWWIoUTuvASjakFsRCZmUE3ZZWMW15M6DFMMkkF6aM=
X-Gm-Gg: AZFdTZc8e4QYbE3FZh3GkbNxp3qsTxTaT5uZUslGgASR4g5f3+CI+kXoDyTvqJlW/J0
	JbUusKAy8ni+N9LKlQOKbrx6ESK5GCT0JKEw/vKmQYv59t7bXt+sAjLAjMj7iK6XLW5rndMPsEk
	/qsyFc9ZynG86ItfxC/caA9MiWY16ked6HHTVinOqRx1Uh4xA/GQM8hRPnv7F5WeJAvifUx+284
	JUQmUIN0GLgNRxk8Uug+LdmiRBJ0/ag7ld7A7eToiyF41QA6//1AUj7B39BulLz9s17VENjzmJs
	F1wFFii00yJsLKOrQ3/vvFjHqlVlg0DxByBd8DZ04TvGPQpo8C5fgkdR7Sll/fVqlING+d1njNg
	qLQiVaOeXxGBt0x+/pZuq7GU+lfNtGXqEBIPI/0ukv5NATg+zc2oW4LUNuNU+QNUz2AcR+5VD5B
	g2Pol2
X-Received: by 2002:a17:902:ec8b:b0:2ed:2e3a:1fa4 with SMTP id d9443c01a7336-2f1ba2569b3mr131978105ad.62.1796701594384;
        Mon, 07 Dec 2026 19:46:34 -0800 (PST)
X-Received: by 2002:a17:902:ec8b:b0:2ed:2e3a:1fa4 with SMTP id d9443c01a7336-2f1ba2569b3mr131977575ad.62.1796701593803;
        Mon, 07 Dec 2026 19:46:33 -0800 (PST)
Received: from hu-jkona-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b793f321sm58800275ad.46.2026.12.07.19.46.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 19:46:33 -0800 (PST)
From: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 09:15:54 +0530
Subject: [PATCH v2 3/9] clk: qcom: gcc-qcs615: Register set_hwmode_dev
 callback for USB, PCIe GDSCs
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
Message-Id: <20261208-usb-pcie-gdsc-suspend-v2-3-9d9ef2e48434@oss.qualcomm.com>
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
        Ulf Hansson <ulfh@kernel.org>
X-Mailer: b4 0.14.2
X-Proofpoint-ORIG-GUID: sEBl1q00SPzfEqiz87BkKdWe5jQulECm
X-Proofpoint-GUID: sEBl1q00SPzfEqiz87BkKdWe5jQulECm
X-Authority-Analysis: v=2.4 cv=dJszC+Zb c=1 sm=1 tr=0 ts=6b177d9b cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=zroWNzDgHOBiqxzc7EQA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAxNCBTYWx0ZWRfX2Sy7hFmP2IFN
 B7TvOFseHyn9nxAtbExhNqL0+8fNXlwkd1tBw90GG5p4/BUvaFkOJ6YEQnz7+zFagulWI00H/UA
 ERLDp0z8anAdBb+EbOulZPmiPB82H9U=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAxNCBTYWx0ZWRfX34HPPYXBG28w
 3lcn5zPBwwuj9RVASCF9h3Q/kfFDch8J+Nn5Px+QRcnbF5tQ3a3y4a2UsYa55eefgifBtv89ztg
 HFjc2hmS4aw6d0M3JrncPfp5sVSQZbQwhTBLQlODnQ2SYbSTDT129ZSLbgL/XbNolCEdWjmyL9u
 WP8L2Ls7N714a05DgPdzOQg0iYwbzRDih7V0HtKRPZVkmdM6ny+xd1kV2yVTJ62oolNuoybDaG7
 dg//v5a9EaTml775QVhns1tpi0HfZ9qR88dlJ3FsBrOtkr3J0HSiWQnUGPsEXTKqkUMjkB7V6bk
 nBHycTM7a8XXfdQkRHCzMSHSAgPo6cEJeIm4FvczOmlgmsuhvwhBB7Pe0mz7v3t4uCDD7KLvm32
 k+Z8/Fa24h3h3D7+15bNMBe33m0O7+boYEbac2AdeexiHC4WWAM3kEsEvqrOzd9BW6UU3VYbHH9
 04OnOCcI4DNrcekkvmA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 adultscore=0 suspectscore=0 spamscore=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 priorityscore=1501
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080014

Register gdsc_set_hw_stay_on as set_hwmode_dev callback for USB & PCIe
GDSCs to allow the USB & PCIe consumer drivers to keep the GDSC ON based on
the requirement in USB host mode and PCIe non-D3 cold usecases.

Reviewed-by: Taniya Das <taniya.das@oss.qualcomm.com>
Reviewed-by: Ulf Hansson <ulfh@kernel.org>
Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
---
 drivers/clk/qcom/gcc-qcs615.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/clk/qcom/gcc-qcs615.c b/drivers/clk/qcom/gcc-qcs615.c
index 4c7d44187dae420d8e7358b0caff8b26723286e9..db0d8fa2555e24fa7c16715762254d715ff21239 100644
--- a/drivers/clk/qcom/gcc-qcs615.c
+++ b/drivers/clk/qcom/gcc-qcs615.c
@@ -2654,6 +2654,7 @@ static struct gdsc pcie_0_gdsc = {
 	.clk_dis_wait_val = 0x2,
 	.pd = {
 		.name = "pcie_0_gdsc",
+		.set_hwmode_dev = gdsc_set_hw_stay_on,
 	},
 	.pwrsts = PWRSTS_OFF_ON,
 };
@@ -2676,6 +2677,7 @@ static struct gdsc usb20_sec_gdsc = {
 	.clk_dis_wait_val = 0x2,
 	.pd = {
 		.name = "usb20_sec_gdsc",
+		.set_hwmode_dev = gdsc_set_hw_stay_on,
 	},
 	.pwrsts = PWRSTS_OFF_ON,
 };
@@ -2687,6 +2689,7 @@ static struct gdsc usb30_prim_gdsc = {
 	.clk_dis_wait_val = 0x2,
 	.pd = {
 		.name = "usb30_prim_gdsc",
+		.set_hwmode_dev = gdsc_set_hw_stay_on,
 	},
 	.pwrsts = PWRSTS_OFF_ON,
 };

-- 
2.56.1

