Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798728851;
	b=0sSX7v5I+YcBKtcOlyoIExR2FBsTIBeJcxhMsXPSvAexqoiq7mpsKZinIcdorDIPlH1y
	 jwwVdfDoNjlTe/ZFIEKEm2xa5ZpPr511KxxQ4DzUgS4AN7WI4yJZZDoPVo1kJYWslv5ls
	 DZJWndHzj46W8BaJacYJsCxbAl6Vu8L/+k8OdCTSf6KM5ob+3XmkNeb83zHWaEbTXlNcf
	 JdYrj6rWd9JX4zkCdHbo30lhHFh4lLxOfSZsLIc2dx6u2YCqHLMBCn75fPVmspzu/wP3f
	 XWPO8MNQcTsVc4+2D0FdfcQq617WlVUjgaWKIYV0qSnazuTFM1zN36/7grBnuBsIvLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798728851;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=dzCSGwc8Q30yvhUVw0pJPiyoNGuXrr5F1+YvOz2JNHs=;
	b=H+xajyXOxJcY6T8Appl1mxa/KTaoYo7mpaFEt9oWWiFo7x3Wdr/oSAIXL4m2iSONaM94
	 pYtLw7E69JudeRtY92bSNKVG4SavQNkvib5tAc6IxLGN4+WdiQqWWuMs8XumFPuumTenh
	 QP44EFcF64V/4TeYo2FEaokOD7Xfck3dhdAJrAf5Pd2sVHCr1Le2LdQHPb6bG22eTGF6C
	 XaHFJ2+xOsbMwVv2lGtrBR2Fdnvc9QzPIWtUW3X5Y+nvxtiYAQuGEkLBERTAiqPgRN9iK
	 h2Y1FOjx4eDqo/6fHvAM3BAB3O0jwfCoScdpUeHV4cscl11sql2Q3xbAfXdm90S5RWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eI3+j11S;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h3tfkCfG;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 484CC606A68B
	for <linux-usb@vger.kernel.org>; Thu, 31 Dec 2026 14:54:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 484CC606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eI3+j11S;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h3tfkCfG
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BVCgBLe1027735
	for <linux-usb@vger.kernel.org>; Thu, 31 Dec 2026 14:54:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	dzCSGwc8Q30yvhUVw0pJPiyoNGuXrr5F1+YvOz2JNHs=; b=eI3+j11Sxx7U42RA
	+1uI/QrYHR+CrGy/9GYq/U3Hlcl5/qLTL6qFO32rh70fTxQZqJdCpyzY7suXP9RR
	iZ4/YPNPg76CWvIVB/fYiC8fbceSLt37Ni1Jt8U+Zy++DcgqOOkcmvJ/EwbE76RV
	ducIfiuECZEiD8TnrP7wrMvPTMG7KRyC3YZ9z2cA6e0C/fUOCDlXQRiL7gucIxBF
	qspEttD6IyiTVuBqF1ppuwQjV767XhIZrh1SvutL3H/QMajAT4a0G64DCt7WKimh
	K6y09Ss7XnEENoyjeafxaJfh8+UFNm/1X9p3aBUsz/MvbFag5sneBPqs0t2cy4EN
	X2YUTg==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jw9bxa4f8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Thu, 31 Dec 2026 14:54:09 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94e09c4d687so1097010785a.0
        for <linux-usb@vger.kernel.org>; Thu, 31 Dec 2026 06:54:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798728849; x=1799333649; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dzCSGwc8Q30yvhUVw0pJPiyoNGuXrr5F1+YvOz2JNHs=;
        b=h3tfkCfGtluUWebUDyd2HqbDoCzECgQg5rYm3AvTJwabNQC0vtp4wxdl0i3gzcsAk2
         6EHcjxP9jQB3OgM/ZNURCCSf76ptC/BvRPBBlMgedyFMfQo6o0aZRjj3rfSNN0MybsC1
         dR6SeeJS8hV+Yzf2BMPkeXd1AxtddIaHUMDcvCy4YhD3iOtHfUMX//dSdb0EwVEMXG+s
         B0uzCBrkqqD2rJPkgPVeo5SOKshtnTvxUq4glaVbi8w/SZzIbCwUx5FUnTpt7VSQgGO2
         b0jLvzw4Euc/xTFIjY0QPdVssoeRU3GVK5BlJitAmQczG7ogkbza79irJc1qgdExEXvj
         j4TQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798728849; x=1799333649;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dzCSGwc8Q30yvhUVw0pJPiyoNGuXrr5F1+YvOz2JNHs=;
        b=QMVxhdztOTmv85y6NmbKqjOz6hhdaFq9bTM13U73Nu46LlHgg0tG2yzXRugAVQBlwZ
         r7Ff9TQpSio8bscly+U3kf5/askCesESvaTCxs5V8PeNGiFtawaoV0psV1dKrq+iiRUs
         aTysomyR764s7Y6pd5UYcEygyQPhf8IeKarNZM1KyD0mu6JHqhPyzq/NcIwngijevV2t
         9bXPlNL2fU5oXfCUUkT4yETO+OFsrt89uODsj7VZoqsetf3WyVdyDuKjAU+UsU93q58H
         mMRV0iKU6m6pelVSB/1iTn7bcFiRrs7d15Ck4kakqRYLhZCzm5wQQp97o711VEwhjboB
         IQYA==
X-Gm-Message-State: AB4q+uFVS7s5naCbdfPnvDmvCCoR4XunFF8FmZ3h+YHfR7tYkr5nSp5d
	IdNpZWX+2ME+yPFqb8Ks7kNkl01CLT1qXq9X5vXxyBcb0b0WWqvVbZ4vZKC2uhkvoXHsfEOOwDQ
	pm+8FKZoackLegh9vUKI6x1ebNBxfDF5oWU1l2jCMGWlbx+N7UJvLEPF5BIxhej8=
X-Gm-Gg: AZFdTZc6J/oBMWL1Efd1989DYE1Kzf31ZvIuR+GcCVsWVGeHcN7jpNA4VKR4GOtu99q
	/pQ/If/9noHGKUngfaJf+PlT4VJtC1OAIN0AJjKavzJJsQEF+khQJILLM+kzTQx/BBKt3A1hmQO
	+yjjwVCjK3LArN6PjNzZOjB8qSL/eCSXR0EwUUDsj/MMIfiqdAP3d/BurfSIEMEBE8I6MbOCprU
	lTtFXJHlZDU0KmoeLPiKj3IbRgN6eNA0CINhwOnWuKRnNtWJKkdtsF0E9xQ+9HYvvMBvdvIg292
	E9H1tGOnsZ90P6pbO6+1z4JPAoS1HAm7Hzxx0kLgyp/MLdTeIK79Ga0+GXXBYAxvN6FsrEMo5dm
	582DvmZiaIcKWRu6RTvwGYrKgALf59kQ4TR6rELkteA7YILZGFkGz6I5D8SJDFJoou6OeE7s7Ig
	rHCZowHG3jBXqj3UzyqfoYCXBSTYDF5dUzb8yjhoIn89hmsJBsYqQPMozI7bXgxBu7UXvuUAfJ
X-Received: by 2002:a05:620a:2946:b0:949:60f3:1cdc with SMTP id af79cd13be357-95629a30f11mr5662430885a.10.1798728848500;
        Thu, 31 Dec 2026 06:54:08 -0800 (PST)
X-Received: by 2002:a05:620a:2946:b0:949:60f3:1cdc with SMTP id af79cd13be357-95629a30f11mr5662425385a.10.1798728847997;
        Thu, 31 Dec 2026 06:54:07 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c42e1ac8e1sm58426571fa.26.2026.12.31.06.54.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 06:54:06 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 16:53:53 +0200
Subject: [PATCH v3 3/4] usb: chipidea: msm: keep the glue device from
 runtime-suspending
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
Message-Id: <20261231-msm8974-hsic-chipidea-v3-3-dcf4819fa96f@oss.qualcomm.com>
References: <20261231-msm8974-hsic-chipidea-v3-0-dcf4819fa96f@oss.qualcomm.com>
In-Reply-To: <20261231-msm8974-hsic-chipidea-v3-0-dcf4819fa96f@oss.qualcomm.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Xu Yang <xu.yang_2@nxp.com>,
        Peng Fan <peng.fan@nxp.com>, Peter Chen <peter.chen@kernel.org>
Cc: linux-usb@vger.kernel.org, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2462;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=TxhP0x49kAGnS5G1+gPQWsm6U/fJDCG1Ic/F8/z3kQs=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7ZZTrtdzN6NPY1iG47YHdB7cchac+bD0m2M98VTWEIi/
 uZe9kzoZDRmYWDkYpAVU2TxKWiZGrMpOezDjqn1MINYmUCmMHBxCsBENp5k/8Xc3Ka8sTglqPl6
 15HTbOpSpa+CWA90yBQt+3CIteGPmo/wDsU78r/7vn2falmmx8PudmZN8z7TR7GH+XYcUMqydgn
 T47+he5S9R5IvIzH9n0Tx/vC0OB6GzDT7Cfcv7N2w2XyD5i89DvMDVTrJ1+uexOfyu0aesGW5/F
 B56a/iFo5cUQXPyfv1kyc9dZhYt7o94ofbBkYe7Veyj8z8b6wXP/tP3VjsYYyn631uTZmlrLmb+
 TzWa55z2Lhtium7JQedpydsWb9/Ks/2n14nvWN55Re2vUuKOB40xbcgz3H3swXbxaep++2wvaOS
 PjUqenG1p/R8pUMtwp0977OLdJZdVEv7uluaNdQl76MHAA==
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: Js2KsnhRsSzjcmNIkKFNScT_b1CpXAh3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDA1OSBTYWx0ZWRfX2ASjGGhdUJvD
 lRw5vYQroyI/MAECj3d+SB8kmE3FRRpBfjQWmu6UW3Z3tWTLvT2Jz0e9lzuOWZNzRQdRLNrLJEw
 uosv9AzY4rLDV5j8eTJFeSVGtaPXBMBx0Z1uAE7UA+JOGePZBGy8/3Qhmffqc6fhadXnQbBn9Vh
 zKIjDOSC9JpBT2xn9ZJCp9EuagOtWI8+w/vNef51Ayx2oaNmZiner8DkkMlRY0yU/rNYIDpyZSD
 9rwKj4logJqgDPVl1BDQBz2RgrjkEr81wBKSkvc0oSRO18UTE6c2kUzmNt9WCasDVmffLVp/R7i
 Ved4IH/gPZw3ON9kGJqY3M3xh9qm4N7jCNeXPLXpUN9PR/CiQOwbaLFjEB1n8BVBBJfT1FksTT+
 CJD3rQSZbz2X04wgLCQcmuhayJXOmVfLyVcM8u885T5ZfMolgVssD3ay9oEVqeBRO9x2mHjnkYN
 yP6QOy1KJtVv+lH+X3A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDA1OSBTYWx0ZWRfX7FGB7ofGDEUJ
 PFxkX9mqSbt+AEsfgDfStfVqQChRX85oq15Ewe3/ugKu1C+KZHBdxcAuDo344RCWHMNsbPMNpE5
 W3cQsBQ+qADOeKpDeqBltA2yHwL0x6g=
X-Proofpoint-ORIG-GUID: Js2KsnhRsSzjcmNIkKFNScT_b1CpXAh3
X-Authority-Analysis: v=2.4 cv=e9qT2qp/ c=1 sm=1 tr=0 ts=6b366c91 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=VwQbUJbxAAAA:8 a=aEFnoTTZfSHi3EjCAAcA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_04,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 spamscore=0 clxscore=1015 malwarescore=0
 lowpriorityscore=0 impostorscore=0 phishscore=0 priorityscore=1501
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612310059

The msm chipidea glue enables runtime PM with pm_runtime_no_callbacks()
and nothing holding a usage count. The ci core child does not enable
runtime PM, as the glue does not set CI_HDRC_SUPPORTS_RUNTIME_PM, so it
never keeps its parent resumed either. Right after a successful probe
the driver core's pm_request_idle() runtime-suspends the glue, and when
the glue sits in a power domain - the HSIC instances live in the
USB_HS_HSIC GDSC on msm8974 - genpd then powers the domain off
underneath the running controller. The EHCI register file reads back
zeroes, an onboard hub's connect is never seen, and subsequent bus
accesses into the unpowered block wedge the interconnect, eventually
taking the whole SoC down.

Take a runtime PM usage count on the glue for the lifetime of the
controller, so that the domain stays powered.

Implementing runtime PM for the controller (CI_HDRC_SUPPORTS_RUNTIME_PM)
would let the domain be turned off while the bus is idle, but it
requires low power handling for the PHYs, the HSIC asynchronous wakeup
interrupt and restoring the controller state after the domain is powered
off, none of which the glue supports. Keep the domain powered for now
and leave runtime PM to be implemented separately.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Peter Chen <peter.chen@kernel.org>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
No in-tree device tree places the glue in a power domain yet, so no
existing board is affected and no Fixes tag is added.
---
 drivers/usb/chipidea/ci_hdrc_msm.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/usb/chipidea/ci_hdrc_msm.c b/drivers/usb/chipidea/ci_hdrc_msm.c
index 0c17c662c7d1..e6138c8c73d4 100644
--- a/drivers/usb/chipidea/ci_hdrc_msm.c
+++ b/drivers/usb/chipidea/ci_hdrc_msm.c
@@ -262,6 +262,7 @@ static int ci_hdrc_msm_probe(struct platform_device *pdev)
 	ci->ci = plat_ci;
 
 	pm_runtime_set_active(&pdev->dev);
+	pm_runtime_get_noresume(&pdev->dev);
 	pm_runtime_no_callbacks(&pdev->dev);
 	pm_runtime_enable(&pdev->dev);
 
@@ -279,6 +280,7 @@ static void ci_hdrc_msm_remove(struct platform_device *pdev)
 	struct ci_hdrc_msm *ci = platform_get_drvdata(pdev);
 
 	pm_runtime_disable(&pdev->dev);
+	pm_runtime_put_noidle(&pdev->dev);
 	ci_hdrc_remove_device(ci->ci);
 	clk_disable_unprepare(ci->iface_clk);
 	clk_disable_unprepare(ci->core_clk);

-- 
2.47.3

