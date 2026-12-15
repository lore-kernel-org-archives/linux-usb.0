Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797360317;
	b=kElF5G/CpdbNRwK58MZiC7sZL9zeGYR5CwjuH65MSibaVX/YrwoyPeDUY5aGvTDA1jTr
	 EOoogf8D69ziJpSjw1L1G3ksANVFvAahlPbqlS2io1/0pSN0Qmvjs2aBX8rI3tindFuYM
	 hBY17v4OCIunj3x/cHmIulEmsQjERZJLkP0zXAm/DaDheTzirA6Q/Wj3ql2CYWoiu0lOK
	 QkAPhHsw5KwXm1HPI/Dixv7tZZRLFQx8FEI8KSg68727WcEej+v2VM3NHdPutZ9Ln+K3z
	 1yUput0v48ZJdN0dM10rebSOM3Hm72DQcF6jl+My2Jqw4q84SDeAw+q/wgHx0S+muvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797360317;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=1sb2fLTSpZFc/vCcMfGvp1ECX0os+QGC7K8o76K+duI=;
	b=S3bTIiHuJ2dIqG9A2FxtIfDdPWlFHsy0qIqg2z1e1SNW7ILWpmDxgkJzriwR2e43JZaP
	 Nz9OLz7YPR5eonnmDRnw4s4Yegj8h1amjr/hGmTrHct/jnViWikeKpYp+85KA7NJT0NBc
	 7FG8L2IEgAb3scp0z6yRXxRRIjVcHegjhT3H2JvKGL70tTAvDddgLd8aMGbKTgPL/aQ1Q
	 EQitkjWdCwzbZak4n5SBlvX+QQOvhBgMPbT4xAM3lJKOdZD3+53TgCM6414D5JgCOFy5w
	 Pf54TfBSHXOsim+bfjSJvPxaNbqwKiS/PPi8oe1e2fIdvPKkFAkUF7lnX7B7plweNfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Vo7AWPKb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XzYaLYF0;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FD07606A327
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 18:45:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FD07606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Vo7AWPKb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XzYaLYF0
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFGwOvR4031859
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 18:45:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=1sb2fLTSpZFc/vCcMfGvp1
	ECX0os+QGC7K8o76K+duI=; b=Vo7AWPKbysbnB1cPLc+y3PgIHS8JkPtAziwScp
	qvrJcoTsyXAEGGF85bSveTAJYT7prwzc7o/5BUk6QRfvhe75CLI+BG06b9i4ZDcI
	KQGo2pU9wpyR+j8YYnjIkqgROZFzj8tGn4Sy2Y8hDCGZz/9fxbiQaVEqLUiqgvSa
	+AbTO1mVkWMc4vknY9SPUPWm72jA8v/nbPrqa4QogGYPJA4IJ1h4X9C18On/qyIs
	6g/h4j7F6RoGD6imgLVWq/ZwKxA+ktwqgEX/ZlcwSwke16wET8UaOV/nNXixR61a
	YKB+LmJfE3ADabccdC0iJqIIdm22MHpdhLLjqXk93r416nYg==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjvjabyqv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 18:45:15 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-9997828d6c2so239847241.2
        for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 10:45:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797360315; x=1797965115; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=1sb2fLTSpZFc/vCcMfGvp1ECX0os+QGC7K8o76K+duI=;
        b=XzYaLYF0TNa7li7TbMBPZsWRd19A7eqkorzC7zEbhogIBa3flNEZoAR9n9LttSswkM
         hWtQmKVz2Zez0JpHbsZTHwiU1W2hYMantyJADtOPk3uTRytUr6bpJyCvXwwziFAbU789
         oLoAsF58Re7TsaiqgbfSSlZB4AfjMn8/aUSnMH0h08b2sZecQs4piQJuxw/ggTofUzVM
         XmnuVFUMef2zm94KDSoTJg7QLhxao4op2ds1FXnWix4LdNbDq+MzAp3KNpO/C4LZ4dJk
         0iaeoAqT1TOht5PyWBBXp+8EMyzDHC4xry1f4qX3vj2j0pAs+1xcyC5XIEh2twVL14ZA
         JR9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797360315; x=1797965115;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=1sb2fLTSpZFc/vCcMfGvp1ECX0os+QGC7K8o76K+duI=;
        b=qT3dPbb7d3QR/Vl2oQzeaqdV3ofCYr0NA2C5h2G+JK/ZaakB3RuihiWmeHvjinCTwA
         CaS9c39Crl/m/4C0ehanu4X5YWuhw7YNSnlPGv/00VmvsFNMVGtI6+ESdANfanr4CZh1
         UPBVvQihO3Nq/WB55y2np5pcfcDvHAR1mK/6ONL9ftVo0GSiLCIlU+hGTThMGcf1+M0A
         o4b1X419H0LAjDbiPsUuk5b4xf/nfVLW/h3l5cdxPmq7NuRYRKpBLmvo/6u43jwZmWUh
         FKmbP5jNvtvOo0XXhwdKJpBZywck7cAGLGza/zcvN2izPT0QpityzSf6X2NrNXf5a1g9
         uQQg==
X-Gm-Message-State: AB4q+uGu/BMAoxfMnZ9tpVPAUVv9jGfudrI/GSM4vD7C9lDPqF60bnz/
	g7mgc+zB6RJU2Yk+DUtMNWZ48oefneHZ6SrLqxgWMpVSdBFGpJbYdTDPaSlORAKMcEDMnrDDKcG
	uvYRbYOEr9iiNO/2a6NAH+oSveY7vzmlA0PmVLeCs6+EAjb2YYbkydoYBZ/aCRcc=
X-Gm-Gg: AZFdTZdYpSt46UiGn65mmcHYGBh3FR/y71FlmLjUozbcFpTHvcVRQhJJ9L3lp3QT4nP
	8dfXO6G+tLUg5E1ril64d0T2nKwu9FNXdLz1kSS+gEHs/cjFZyyMO2j2qL+ytVxJ4aAMvfpLxH1
	1JCgadJoaYhOf+1i8GjQrJzqqawzD15qWLUF0LLsSsNKXRbz8V9Hqkio6ds+dhNjcM8k+sWtMpT
	jkczt4uaS3c52vVpHDKwQ20B5zIGUZCCPCQH1H8LfEYCnF0I//QN4J8eEVgwuBWloRxde6fZYKv
	TKaJeiMXkbIotx0NhnBYa44gpbPveyuyrwhbRPxcTrnV+yRlyWzlFQ4ph1nmy1t2Cn2ec/tG5gu
	609qJpglEhlZtiqLHIn5nyrSPYU64bhDO4W85u9TilqVxWckrkOQd3piTxp1rmtbcVtE+yQaHxc
	i+5f7wWRwIambI0bnJaq50WxSWq+IbHvN1MraejOJ/rwbly4udhzwzUGmax4R+G6+zDK8bppjl
X-Received: by 2002:a05:6102:4188:b0:7c3:9b8d:5124 with SMTP id ada2fe7eead31-7dbd0396036mr285354137.18.1797360314502;
        Tue, 15 Dec 2026 10:45:14 -0800 (PST)
X-Received: by 2002:a05:6102:4188:b0:7c3:9b8d:5124 with SMTP id ada2fe7eead31-7dbd0396036mr285334137.18.1797360313977;
        Tue, 15 Dec 2026 10:45:13 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043d4e3sm654761e87.75.2026.12.15.10.45.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:45:12 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Subject: [PATCH v2 0/4] usb: chipidea: prepare for the MSM8974 HSIC host
Date: Tue, 15 Dec 2026 20:45:03 +0200
Message-Id: <20261215-msm8974-hsic-chipidea-v2-0-0e15b4f3ce6c@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAK+KIWsC/yXMywqDMBBA0V+RWTuQxEeNv1K6iHE0U/BBphVB/
 HfTujyLew8QikwCbXZApI2FlznB5Bn44OaRkPtkMMrU2ugKJ5ka+ygxCHv0gVfuyaF1uqiUs4q
 KElK7Rhp4/3+fr9vy7d7kP78ZnOcFd2K7onkAAAA=
X-Change-ID: 20261215-msm8974-hsic-chipidea-9a1350a90e34
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Xu Yang <xu.yang_2@nxp.com>,
        Peng Fan <peng.fan@nxp.com>, Peter Chen <peter.chen@kernel.org>
Cc: linux-usb@vger.kernel.org, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2146;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=IkTIfkHtNyqd1i7w4PzkvvUzKjPB7SSyp8UbGCVmGaY=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIYqw1sIhmPDugP8DmiWfoswZj5d5yjHze4KrQ
 RCxM87WtXyJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayGKsAAKCRCLPIo+Aiko
 1X0tB/4nTtZ687SxQEKih3kl7MURpeMKJPwviDDK1uyvJ3/P7AIyHkWhkaL/OssP1U2RYSgnF9Q
 iXW8tTpfEjvUIbS1bdunzmMVm3GEsSmVVt5uHTZX4YNpO/ci5r2Cixxnr2VKqFmBPJSYEE0iJge
 iFzXaGyKeHUJL/6XVyipcardX3elGxRggRI7A4vC8EaTw5P6d82nF5w+j/LhrSSZzIEsO6/jFPf
 4Yhel60Rj+/8C1bQsQvC3UIQ9glUJGQ4gI9sPjkVCVYuo04bjUFOn2KnaCjRrMegNqgAYRzJZqd
 cSH4ZmSudoYF0Ands0R+edzt6eXFfP3tpbYzjs78kzL6T/d/
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA3NCBTYWx0ZWRfX0Um0Zh2+3hQr
 Kzruo5ZoXsR38JMtyS+jiZbVHIvKkXfvHLblxRcMAzVBF9WHXGxFLFEMiMAyoxKUU9MvmVdp4We
 KU+U4Z60BRVkNy7AsQLBcjKqBwixK7w=
X-Authority-Analysis: v=2.4 cv=ba/+w+PB c=1 sm=1 tr=0 ts=6b218abb cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=bC-a23v3AAAA:8
 a=EUspDBNiAAAA:8 a=Omj28KKpZ-FVR-s5TiMA:9 a=QEXdDO2ut3YA:10
 a=o1xkdb1NAhiiM49bd1HK:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-ORIG-GUID: keM55Kovn1SgvvewnQy-lcHh7gD-pNfg
X-Proofpoint-GUID: keM55Kovn1SgvvewnQy-lcHh7gD-pNfg
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA3NCBTYWx0ZWRfX6dh0mL88uI1x
 Bebn2jU/VYhfFBv9+d0wdo49w/B8ztHd5z65nL3n2CNcgOg/1VQxrGvXikVNf5Qp7KpTQ5tBIag
 OrHpgHeR/L/uKO36ryuoIe61lBFKgxMAsgYt/r5cSySx2FaSo80mjlvWyECN+DNNIvg7PnrA++X
 YdPekpHT8dOBc8Zsv7J4qrzwbPPGv2GlGFVYJnnH8mTKzDGlaKu5BSLPSmryO0kfzlRclrsrTlG
 nMaW+3BBeSpXFp4KbmQAqv+jFB+RWuqT3/6q1LzyCnFBsLvyjhLpXmLOvF7m9PY353VHRF+9Cq/
 SRO8ToAmdqS98Vid2hlxOnD+RPZqLnh0eGtS9sGIwlf0fHkTJNQe+AiXF2Ijg3kmAdIK//OpRsU
 t/DKPq2y8IDhgnGPZqWCmIsMU1YO248FkJGmc3eAFt8TZZY4rzQSTMaEkXO6lJoWyoxy82h1F/r
 VIXG/4pEQjjBAGEujSQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 lowpriorityscore=0 phishscore=0 malwarescore=0
 priorityscore=1501 suspectscore=0 bulkscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150074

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

 Documentation/devicetree/bindings/usb/ci-hdrc-usb2.yaml | 6 +++++-
 drivers/usb/chipidea/ci_hdrc_msm.c                      | 2 ++
 drivers/usb/chipidea/host.c                             | 3 +++
 3 files changed, 10 insertions(+), 1 deletion(-)
---
base-commit: 25e3826fd0e2526f64bf8b664a2da5ea970c2ef0
change-id: 20261215-msm8974-hsic-chipidea-9a1350a90e34

Best regards,
--  
With best wishes
Dmitry

