Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798728846;
	b=41Bu8SIZsHGrN4+/HsGBPzv+F3LDjW3qF0nE/mjAyP80tzHwTkTHDuinLKVT2FEgmQJ0
	 7EPFtwwDy93IFNAi2pY1Por3FoGQaD4tSgtgsJAOzvohoghpnxo0kU5RW7SVZoWAWVd6H
	 eYGFVxxb8OqCshWC1a7n/H4OOifq5PC9dSz0ggutHeChK7wVzBGjabcvXnHKSp5SlCD65
	 MF/zA46Fixx5TQL9sVFtfHsNXodArI6fuxg/4nejqwMG48sycGKePzjgcfYgaSbbRRhb2
	 V5/XBBvXy33+J1pPg84L1Ltll7J7R9mO+fkYwExtCy2fCLzBNjqq3LgPwM3Y2gm4O3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798728846;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=6JCepWu0PowlM7Iy4MFlHLmXNNou6ruP0NhS3p/D+wI=;
	b=HQZeldGn7TCA8EEmu2WO7Qh5kFqErl0KAEZFNlwIo8sKSQ7UAAf+qoWnsBsLpR3S+MkQ
	 2xRR6J51X0Dmb3HKp4uXYDqqfo7ByjsFHUNLkW3RESJiAraCSp9iMjBwlP9tuM0/MmoBv
	 Uu6zW/LxodFXNvZB/JUC8/hlYgvyYDZ/4llV6sJPNCxMHTBTUE2Sk8A5RdzPQJ2e0dSG8
	 OKt593mFt0jbWhNBfpb11OiU/IwH6H+6Eiw4aMdEA3WACY7w8hlI7giEETTNmrAaEoSbZ
	 hLlBvH262khOzVAUSSZPYNpSX7AS9qqIpAEx3mlSzfuV3AAk3O8jFmJIgnFoxKGyTsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OB2H9ERj;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Fw7xRw9w;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72596606A683
	for <linux-usb@vger.kernel.org>; Thu, 31 Dec 2026 14:54:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72596606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OB2H9ERj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Fw7xRw9w
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BVDVM8Q1872130
	for <linux-usb@vger.kernel.org>; Thu, 31 Dec 2026 14:54:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=6JCepWu0PowlM7Iy4MFlHL
	mXNNou6ruP0NhS3p/D+wI=; b=OB2H9ERjjDQPnt/BGO1VG9rrChCSVHp0NQSNbJ
	lhCPKvYlV/M8AVFSegYZFSZ2sTJNRF/I0JT45uWeG18ywkn7rcN1xRiCGt+RO05r
	OmYtB/rWC1rZPYeLnaDA9oBx+pywmDbTJPNCXPnNOX7G4e/jAHRear/MCl3GxA5F
	jObRkRYiaKvLXh78rqGTsk8YMj8Meofvc2RZcyDCteoA0q33ZXkm3rAUCAa2K4nT
	NPZUUYhTkif3yV4Gaq6ecwdR01Kx9RlUZRyjt0cQLhWgbOowA6bclmSZ13YX14Wj
	iuZZbXk6PbPIVp/QlurpVB9eEPIOxm7h6N+93L0DGLRCuRHw==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jwr0kr5yv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Thu, 31 Dec 2026 14:54:04 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-95370f75e01so1088373085a.3
        for <linux-usb@vger.kernel.org>; Thu, 31 Dec 2026 06:54:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798728844; x=1799333644; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=6JCepWu0PowlM7Iy4MFlHLmXNNou6ruP0NhS3p/D+wI=;
        b=Fw7xRw9wKwjU5ys7bDZCklF5e1s5lvbCSmKnDLsgTUoZkJkERT9cDilqGwW87DLT3H
         ErAqBC02RoG1kP8Zqbu2JORlEh/AdLznmBICJDx8iu+BE28vym7JqFicbO7vMZWUN5qw
         yFYsczZxlX2eMok9l1NpKYr6l8gj2V2o3RMbUWIlGqf4q+/6gzA4jPv0UkLwRAzwIGab
         0eLb6OSXVieYIyvYTnqwqEjzOUgx5nanwfeFY1RmzZ0xrn7MUcmOJzCZGLMdxYaSEqjO
         1JxmgP0neXjFBmglySHPMZXaiK7stFtBn1O5dey5BcGqdiJ3Q24GhQ0MwVXtShPLMk5j
         BBvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798728844; x=1799333644;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=6JCepWu0PowlM7Iy4MFlHLmXNNou6ruP0NhS3p/D+wI=;
        b=FEGPzdR7RppPYzGVCAC13/rDInfoDvjJ4IMYIVOjRyPb+K7ZkPyoAhPHppktGQq5QS
         qfAhqVeL7c2ZHt250x3TQzhD8VGuvhhaFMgLuKTKsdw7gGAPPPl7h1XK9zp3tG8lSGsG
         wbtPcpIlbJKe2B2OPYSUJNpccWrLX5tIUfk81WXxHv57nMFf0QLl76et51gqBxXs4T4K
         dWe/kAV5iO5t9BIVzwI0Lz8PAmSxOxJ6kI4OBxXUVlmwp9McSaoTjagMCm7txrWs7F0g
         jeIogqehft0IFWZAHpgJiG7GY73JyBaGNh+TPsf1Vdg1zKgWyaHl0WiLtyTwtEwhZ/du
         gjDg==
X-Gm-Message-State: AB4q+uE/Gbc07DdmmfGMXqeLmCSESZuFRnzR2pLHhUt26qTXphAGD1FZ
	SkxHbRCzJVKBjj4OH8o36UOv9/RycSpW5kjCqqUgBLmkLh9SZBE7Gh9s8GP+Gb5HLjJ6lltbeHQ
	O/onlxaQ6gZONezR7iClrTJJVIdfo2Fum7+TWCfXwCcGld3HkxVArCwi3jwGCIHM=
X-Gm-Gg: AZFdTZfIi7lHKbQPn5iFEWEhUYBydjoUS8uvvKH0O70RBW8x7uiRK2nl8bJdGcicKsy
	Di1KBoPn9BsCpgZyeI2Ay7MptGZ6RMADwrdxwioVIonL7zSJ4ouJWDBxDriBb7GUWgrabGiuaxB
	SKc9aMXPfgrYwwba1M7ym9hpxihj5ENMjh1Efxa6qBTAAppCDQSZZgEn7CvYKut40FvQ3KiZPST
	5i+EF2w+2VBZcNk1xsfbFzEiPTFaNWTqei3jf9qH3bq70+c8xaJ+rSnGORIAw4MrsIFJ+UvEagB
	FCf2NbGEwJGcQIMHu3hWCIibwDv2f6BwDhdgl731xMRSkXyg8RT0abo/DCaHUnzEd7Y4V2StH7M
	mxAxZHrDWR9CExItccyQf0Yafmn7Q4BFcvoZDUsuxaov7r9UD3iFJ1DhtTNPr6XitVS1yzr4/73
	VJmO5uQm/x4iGfytbnMSrDxGV0RSjFaz+RxGZMWIjjL/X8rtYtUkJtVq+gM4UQBAiYhdLsWLt2
X-Received: by 2002:a05:620a:3720:b0:95f:582:cf58 with SMTP id af79cd13be357-95f0582cf5bmr3221821685a.69.1798728843496;
        Thu, 31 Dec 2026 06:54:03 -0800 (PST)
X-Received: by 2002:a05:620a:3720:b0:95f:582:cf58 with SMTP id af79cd13be357-95f0582cf5bmr3221815585a.69.1798728842839;
        Thu, 31 Dec 2026 06:54:02 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c42e1ac8e1sm58426571fa.26.2026.12.31.06.54.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 06:54:01 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Subject: [PATCH v3 0/4] usb: chipidea: prepare for the MSM8974 HSIC host
Date: Thu, 31 Dec 2026 16:53:50 +0200
Message-Id: <20261231-msm8974-hsic-chipidea-v3-0-dcf4819fa96f@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAH9sNmsC/4WPS27DMAwFr2JoXQX6WFKUVe9RZCHRdM2ijhPRN
 hIEuXvl+ADdEBjgcR75FIyFkMWpeYqCKzFNlwr2oxEwpMs3SuoqC6OM10Y7OfJ4jKGVAxNIGOh
 KHSYZk7ZOpajQtqLuXgv2dH97v84785J/EOZNtiUG4nkqj3fxarbcfx2rkUoq1C63vQX08DkxH
 25L+oVpHA91iPNr7yp4W+or836AyIlRbiGaT03oc1Aa/dFDMjY6yDr61AbrdWhjdC50Cp2HKnv
 9AfyrxgUfAQAA
X-Change-ID: 20261215-msm8974-hsic-chipidea-9a1350a90e34
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Xu Yang <xu.yang_2@nxp.com>,
        Peng Fan <peng.fan@nxp.com>, Peter Chen <peter.chen@kernel.org>
Cc: linux-usb@vger.kernel.org, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2626;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=4FwClv/0yP0MKXefxL5O8iqXOfngsu3amCDIVCqNtMY=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrNmyBmSQ/iuv5QrxHBaydCahsi0i/eFM5TK4b2
 FBAaOGhnUSJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazZsgQAKCRCLPIo+Aiko
 1SNTCACeb0/ZxuATzA5BkYiH0KDoEIM+ajpnGC2NrrwRBoRYCHmwxHI1in/WuF2SXECGzrc7rB0
 E7R/K6iwITWMEaCZhe2xBBNmD0BKmeXYYUbb0A60B9+EcYU9o2LW+kAhG1uaUNMKRoILTBqVGVc
 gwOGuY7y5YcCEVm5KdFihtQNUckjp+znO5KFJsr8AbWTTzfbPbR3UWzc6yEDjiO2vq2Iq8AKDB4
 yv3yFsv4RJBYwxUBD38iJMK18Od/+NcIOPNQ57TRGBSyZ4vtAO7mQSzqE8gUhZy/xxGxY3/qakl
 Pvv+Srp/yfLLmh8wvQ3Ys7PkG2b53cQS4TmHJdSaLM5e9FGF
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDA1OSBTYWx0ZWRfX7Ks/tmLlTSQ0
 oeeJsXRGkC7W8R6bkNwcEg1rZTi3Bqop1fstXyxPQpvygiNSERxCnm8GW/H8rAKRS28uYMPmrA6
 BPEqzrvJiocY8pCf0UGjbKRpco5DlMf77CsaItFt+/Kf8j+7yz9gxYweB+crkovOjDqxdJOavtA
 mlJgLIPd9k3+xGwVt4MnhyIeBt3i/2NmZEECyBpqKjSp0L1gd+Srf9vzyj3RRStQbzfV/TEdOGR
 An+8Vy9Qk3kUjs99jfZ/TveJmebarDKBMSr10Eiv6msMSWiaa68IzKo4gAz0mfDJhmVEz5gAgMG
 WSPlly8UCY0MOebukpT4oVcDcrpVooTV3Jqh0YVMftZ0epklKtxoFKK8ITPKZI5mzc+OGRUG8Q+
 rgVzxWzfBpBGj8pkKiJ9es8UFJWRriwqaBNXSHk8Yo42vPhzV8cI7sRYJCMfTywsj+GmJcbO6Yn
 oFN0IOYJkpUI7ksZ8hQ==
X-Proofpoint-ORIG-GUID: 7jN2EtjT2SPGBx_bZ30V8XFgvHuXydcd
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDA1OSBTYWx0ZWRfX7+MpiGJj0cNu
 s5JfogZ8O2lhJ7ubZ7EU81++hrdfmjok39O3xp4LYk01Obhh3I5uQ2wh7shWmZqLo3iCKJ5nB4w
 mjuqWtDMBbq3ve+9OP4lrGOR82gZBEQ=
X-Authority-Analysis: v=2.4 cv=Pp0G/AM3 c=1 sm=1 tr=0 ts=6b366c8c cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=bC-a23v3AAAA:8
 a=EUspDBNiAAAA:8 a=Omj28KKpZ-FVR-s5TiMA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-GUID: 7jN2EtjT2SPGBx_bZ30V8XFgvHuXydcd
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_04,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 suspectscore=0 lowpriorityscore=0 phishscore=0
 clxscore=1015 priorityscore=1501 impostorscore=0 adultscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612310059

The HSIC host on MSM8974 is a ChipIdea controller with a dedicated HSIC
PHY on the ULPI bus. Bringing it up needs a few changes on the ChipIdea
side: the binding has to allow the HSIC PHY as the ULPI child and the
VDDCX corner vote, the MSM glue must not let its power domain be turned
off underneath the running controller, and the PHY needs a hook after
the host has been started, as the HSIC PHY latches the device connect
at the moment HSIC mode is engaged.

The patches were posted as a part of the MSM8974 HSIC series. Split
them out, as they go through the USB tree.

Runtime PM support for the MSM glue (CI_HDRC_SUPPORTS_RUNTIME_PM) is
left out on purpose. It requires low power handling for the PHYs, the
HSIC wakeup interrupt and restoring the controller after its power
domain is turned off, so it will be implemented separately, for both
the OTG and the HSIC instances.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
Changes in v3:
- Moved required-opps to the top-level properties, disallowed it for
  non-Qualcomm controllers (Sashiko, Krzysztof)
- Checked the phy_calibrate() return value, calibrate before the OTG and
  i.MX HSIC setup, dropped the else branch after the goto, fixed the stale
  dwc3 reference in the commit message (Sashiko)
- Rebased on next-20261229
- Link to v2: https://patch.msgid.link/20261215-msm8974-hsic-chipidea-v2-0-0e15b4f3ce6c@oss.qualcomm.com

Changes in v2:
- Split out of the MSM8974 HSIC series (Krzysztof)
- Dropped the asynchronous wakeup interrupt and TX FIFO patches (Peter, Konrad)
- Fixed runtime PM terminology in the glue patch, dropped Fixes (Mani)
- Dropped the NULL check before phy_calibrate() (Konrad, Mani)
- Added the required-opps binding patch
- Link to v1: https://patch.msgid.link/20260810-msm8974-usb-hsic-v1-0-e5f93ea76ffa@oss.qualcomm.com

---
Dmitry Baryshkov (4):
      dt-bindings: usb: ci-hdrc-usb2: allow the HSIC PHY as the ULPI child
      dt-bindings: usb: ci-hdrc-usb2: allow required-opps on qcom controllers
      usb: chipidea: msm: keep the glue device from runtime-suspending
      usb: chipidea: host: calibrate the PHY after starting the host

 .../devicetree/bindings/usb/ci-hdrc-usb2.yaml      |  8 +++++-
 drivers/usb/chipidea/ci_hdrc_msm.c                 |  2 ++
 drivers/usb/chipidea/host.c                        | 29 ++++++++++++++--------
 3 files changed, 27 insertions(+), 12 deletions(-)
---
base-commit: 7fb701e686ca2395cb196a473617499557d0e56c
change-id: 20261215-msm8974-hsic-chipidea-9a1350a90e34

Best regards,
--  
With best wishes
Dmitry

