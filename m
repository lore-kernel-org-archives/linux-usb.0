Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796679714;
	b=kdYRkiYYGe9Bn4r/IWKhWpwWbEv4FshVVsn6djkMCUgcfQLSGzjcP+uljwnRNkQmovJ9
	 rXtaSZ6irU42kU7NcXc+wGHIjG4kn2MfN4Np+ucrbbkM1D4+I0Skmg56uzKsP28yLmya2
	 NXGGT7OnmevlKTggY6QdOZuyt4iJFTo/1jX/glcfID3EKIgd1AIdR6iPm8OHLMdhkUnoJ
	 N3Qi8peQ389L+zqob6no56Hpg94ASA8Ob6vvHCqmd4L5n/dEtf8Im/kV1LRNEyZVQ7nqQ
	 rnrwNSvMhuqk939+BkmRNr+kZ+rZsxw+ab+j0xSpRRrITbJPB+7Kwjzj9M6KEYiUzwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796679714;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=/3Df+EqWbnvn/p7lt0KrJFIAr5QZ5ZwSyX77p4QYFMY=;
	b=cxZZqHFLqukuFdddVqlxIKQJUJPFl0mLJcnDJZ0UnibGjgk1lZfMCwoTxAbFNkj5qscW
	 YSj1/FPfftbZFrdPkFZsRyet0c0PmlLP/N+OFfGi6+7pEU2uvsxH31I4LtLHrQf3H1GgO
	 H4sIHPIwr1DdoT0jmAxLJHHLIxyrvUWILVIoJAQHyLML4n7X/YDuFJ77cM5M/q4bTD5Og
	 lKfKN6xuksFpSXKVlBUVmgetpwTCj8LF5Sfqx668hClVd6pQKf5BZCqyRvI02T9x29NEQ
	 26fcIACigp1U/LikTLkfEIiqHrMnNfL8pieJcs+QSwnTSKKKdnb6QO9tg4EW3QYQwCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DDuxKBO4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iGO8977+;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73814606A31C
	for <linux-usb@vger.kernel.org>; Mon,  7 Dec 2026 21:41:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73814606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DDuxKBO4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iGO8977+
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7L3HdY3818898
	for <linux-usb@vger.kernel.org>; Mon, 7 Dec 2026 21:41:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=/3Df+EqWbnvn/p7lt0KrJF
	IAr5QZ5ZwSyX77p4QYFMY=; b=DDuxKBO4xUZkRKv2ovvmrgNpzTYT0Y9kl0yEwp
	38bLlGa8yiD2d9RhHZiWz7E0fNN3kLgzlG7SDXHbI1vBNcLI0YD8ee43CiPP5DEg
	s5IBdj4peoRqN3uy0eInAlFansas+Z907o2nAf+LpNe197M63DOOSrIVK7cBDweR
	HI0RwtzQBoei1MrdfQBDln5e089zNFLJiFO8bf1h3K6QXIfrRjIwTeFMXuGxpfrb
	df76ZwCrF96WyMV6AC2O5U+cd1NvFrwzhcduAXaG4yyk86imjsEYWOrD3hRgqNmV
	nf8qLomFIWoXzGF0mqN8n1mpCw11RVFVHjtguRlEs9n+z6Tg==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdpk0v320-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Mon, 07 Dec 2026 21:41:53 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-3869865a304so11106591eec.0
        for <linux-usb@vger.kernel.org>; Mon, 07 Dec 2026 13:41:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796679713; x=1797284513; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=/3Df+EqWbnvn/p7lt0KrJFIAr5QZ5ZwSyX77p4QYFMY=;
        b=iGO8977+AaI3TekY7U4c9fRNYXv5v/p5a6+sofcY1oACpPnKLyNRayewBeOHxgb4da
         tbLDV4sFd/6bg0jnZn5wTTzaXXOQRsF/Gpq0n2rLAtYmUyXBVlyCyDAnlwSlqmm0pbpI
         9vvXr8tYKoDpxACIO7S9o3VwdMBFsan0uLpCKO2xgoXiVshXTRrWkP6GM+mSgwh5DuBu
         ryRtfYu8cuDB5zf3CHeJGmDQw8IQpLYN1SlLIkEuGy/+/frUppr4a77Yz5BhumF/+a4p
         AfcPbELuf1v81MD9nNunGUpS1DaeidolebnybAYtWxsUle9htVYgihRwnKzgwrJKFXL7
         izbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796679713; x=1797284513;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=/3Df+EqWbnvn/p7lt0KrJFIAr5QZ5ZwSyX77p4QYFMY=;
        b=0lNx/nQVJObxIOsT4l7Xeiw94i4f4scWyyS6La2Jf1gy4iCybuNLVfxC1piEITRFdg
         +2houwJkxpWKBfWQ1WivYPFz5Vb5h8HrYvzRQSTnum2nhUvhq81pTzyHMcsjDkXYFn1n
         S8gyq6SCjYisSTStPV/Zm06Y7SIg2pniX7MtLGHvq3rz4XP9D5oEEeOXFdZ59um9rYcl
         qNCS+ZBzo05Z7LfulX+4ZFoC8+D2ZwRWmMeisnqq4fngkpPp0YYHOWwrxj16q/9b1/CW
         X3fntabbT/NlOtgA76IuqwSqssHtU71R3b6O4/JEJ0Fs5x/jB1iCDST3stQOp/9Q6m5I
         CTCg==
X-Gm-Message-State: AB4q+uFjxgvPV3/j7oz1gn5IwyEa5EQMu69h2vcA7Vm0teYoB1V63Hk5
	o+V1cA/SQAKsmWW2fcL2G6HZSNX50VISPrfeYdi2t5a9RJRHaUjvu0yfcYqybjMKkUofnEd1xi0
	zhdWSmTl8YSpaNee832bYrNPph12iLxSc0y22Cehl8Rj3LVACuOCi8go+8mLzB5jQaGuOWKQ=
X-Gm-Gg: AZFdTZdlQgyC+jXzRuyxJDIqnOiw23w0XBmQpsgh9N8/i3b6c3f10v8SiYE7j5Lw9B+
	4utzrqCc3nonNkmJjkdB0UUeQoP456v7zQ/d760lYUJEj2o/X+Zfjb0TTx5tSMwXQ5hKlbR/Ok7
	QucnYIB72rclcy7ywEjlYV2J/dTTWpaXqovUmglqEsKa5SRAGvWFw5lxVUS2VzXqHmCnflpImmX
	s6AVQLVX8ll2mzEdDtITWV2cOIrX0U3IkD0aXbtV15QiEVVFDBHDT/bYeCGycsaTVUY6A+1ZBKx
	mbZzq/+lGH+RMbm/qrQZs4pS2hfyiUEn/fQaLt6efd2cNap6ctrTWlk4gl8Q1Bxcq+bJShJtiYT
	EQGtdFkWojk0AhaVnnjPKxX4uR1iYTee9NzD6y7PBju4Xc05rK3FTJbJqAfbpueIcocszum0B6/
	YZOIo4fpbhCUG3McVEd+d2LrhtWnEuc/jDqzKBEjhLkwE=
X-Received: by 2002:a05:693c:23ca:b0:386:a915:8b97 with SMTP id 5a478bee46e88-387521537c9mr12541894eec.27.1796679712902;
        Mon, 07 Dec 2026 13:41:52 -0800 (PST)
X-Received: by 2002:a05:693c:23ca:b0:386:a915:8b97 with SMTP id 5a478bee46e88-387521537c9mr12541869eec.27.1796679712178;
        Mon, 07 Dec 2026 13:41:52 -0800 (PST)
Received: from hu-kriskura-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c602sm68494542eec.7.2026.12.07.13.41.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 13:41:51 -0800 (PST)
From: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 03:11:39 +0530
Subject: [PATCH] usb: dwc3: Add description for skip-phy-init property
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
Message-Id: <20261208-fix-kernel-doc-v1-1-01f96697ef63@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIABIoF2sC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIwML3bTMCt3s1KK81BzdlPxkXaMkE4uUVCML86Q0SyWgpoKiVKAKsIH
 RsRB+cWlSVmpyCcgUpdpaABani2lyAAAA
X-Change-ID: 20261208-fix-kernel-doc-2b48de287bf9
To: Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org,
        Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796679710; l=1244;
 i=krishna.kurapati@oss.qualcomm.com; s=20260707; h=from:subject:message-id;
 bh=VaSv2vWpBOvgpVe5YXU8yKVQvsZn5Ich1H1Lal4cYK8=;
 b=NiYIgvjiiasjYOa1PfbHqphKbcJ/1aUxY5WLKps92ThJiwqxKax5oEKC1NaoCeg2wTefPeKgc
 HYphbBmiX6SBqAphGZdhBqGIEEAKeVuoK73nxoGQUCnFU5kmKqdAGSl
X-Developer-Key: i=krishna.kurapati@oss.qualcomm.com; a=ed25519;
 pk=6PmiuwGCdov3wRO+bdmRlRxRtmJyDKz3ED57LLPVgds=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA3NiBTYWx0ZWRfX0frTgd1/GYMf
 XvpenkoLk65QFbTTXRJLL5ftC9XZUwVjMIF7/5zq06kF3VAzEwQJj+AcgXE1AhZDxEuJGhhqCf5
 1NoCoMrLzwGvSvPyEwhjZHsxvNMiKn7c8b4GBa1at60o5rGkwJwaCGaCr734O10OLJppLSUHSqT
 YeWEzqdo1CNw7uHM72yBwkJ6Z0LIiRbm0xdxLT11Ao22pOXAZ9bTYa75K2SlYf57KKrBNFnliH4
 EvX6zh0ZRqp8rp8FihyqTO1i2ssmghlo1zyobPDgLbMp0XMKaOBuTPjIuo1DoPoCQHwBavwq5kQ
 W9vMY4wpwW24fYZgZIKKv06Nelia9764rUdfKVcF+a5V724GncSETlx6eM0B+tcUPDLJL8MqjnH
 gZjdkWkP+XLhV+dZlpxeF2l3dEu6+9/bxuswp7vlRWMlAh93I23Rdm28Z7/eTnNbKkc3Sp1rw5F
 erOgOQwXzmPCTocISYQ==
X-Proofpoint-ORIG-GUID: tzNY8qsv4knFAxT3BAFEUbtOafS5dAun
X-Proofpoint-GUID: tzNY8qsv4knFAxT3BAFEUbtOafS5dAun
X-Authority-Analysis: v=2.4 cv=SvIFe/O0 c=1 sm=1 tr=0 ts=6b172821 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=8rqaw4cSzSfn_aPyEEYA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA3NiBTYWx0ZWRfX4bakMWR2LfGr
 hN/cZzgh5MZb8DXxlgjCyaJ8lNk0fYzC1A/2of6t4OWU+RafQE6TXN546IZPnYaKVW10dtl+Okn
 yt3l7WYbjDMXKBLG+FVZAMXrwxZFrqg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 priorityscore=1501 adultscore=0
 malwarescore=0 spamscore=0 impostorscore=0 suspectscore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070076

Commit [1] introduced skip_phy_init property but missed adding description
for the same. Document the property.

[1]: https://lore.kernel.org/all/20260914-xhci-skip-phy-init-v1-1-9c46b31a5a39@oss.qualcomm.com/

Fixes: faa15cd73bf1 ("usb: dwc3: qcom: Add support to skip phy management by USB core")
Signed-off-by: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
---
 drivers/usb/dwc3/core.h | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/usb/dwc3/core.h b/drivers/usb/dwc3/core.h
index 294d2736cd28..35052ed371bd 100644
--- a/drivers/usb/dwc3/core.h
+++ b/drivers/usb/dwc3/core.h
@@ -1192,6 +1192,7 @@ struct dwc3_glue_ops {
  *		  before PM suspend.
  * @xhci_power_lost: the core was powered off for system suspend; xHCI
  *		     must not try to restore its state on resume
+ * @skip_phy_init: set to skip phy management by xHCI stack
  * @imod_interval: set the interrupt moderation interval in 250ns
  *			increments or 0 to disable.
  * @max_cfg_eps: current max number of IN eps used across all USB configs.

---
base-commit: d6ed2c3c5bb60dc173b2edf38044695b6aefedd2
change-id: 20261208-fix-kernel-doc-2b48de287bf9

Best regards,
--  
Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>

