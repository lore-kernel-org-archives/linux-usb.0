Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796760401;
	b=qfgGl43YUbMoGTWrouiEx2PB64Hw6I2TPh1DgF0aRnK6aM8mRNUJjgcMnela8sx7G/sv
	 eraAqPEobQBM/oWVP5Mkt2wk/Du8lNGK8TFvlxXBJMZ0In2hvCjhIc7SZknh2FUa8cMbV
	 L+w4YF8eIwd6dbx+yuyBJxSvfb1w3OBelBdkg6EzltKfhXGo7s6oHLastoLf6pwfhTiVG
	 sJaXxFlVqiKFbE8LSTqSS4GYDpnr/Vh6cm9v23AEmTQPBAytD3AkmN1UENiJzNQKcAW8V
	 dF+GJDkhNmgaRxjZ5DjkTkv5nF59UWBsRja0Pgc5hzmMYL8XnYIgYGfUW6xGrD5gwNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796760401;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=GhYlDrfajdwMul8bZZJxlRjwKuENqNSX/IGGIh2IQYw=;
	b=ShcxbvP4ZkaBUkBy1kFOcG1H6/9Qnt+6ejrE1RYoLam7/iWzXSvwy8O4oH2KsEvQyjik
	 WCDH+GaObqLhU890DmbX9MO6q0M8zT2KNnX74+Bnk5m+373FBjgDrO80zOV9q8IA3GzDS
	 /uv0G/oUzX/N7bqQF9UL6jsiyuFDbfXC1qGMfII3ZAkmCDCvYZcPztY5cGStVtWAEGFn5
	 VM/ohBwdAOvStWPhaJVIq035LDdHYoW8LDR05GRKlJRF9e+I2+nS7glbrFFvo0EtSlkrj
	 k6o2de8d4pAQFg9XXO0hcx3T9za91SYyt6lhIJqF2JQXHEs1vkpbBuUt18zQcvt7wiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=S1Ksux0N;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="ZB/r0ZKS";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA693606A31D
	for <linux-usb@vger.kernel.org>; Tue,  8 Dec 2026 20:06:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA693606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=S1Ksux0N;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZB/r0ZKS
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8JrBwt3647439
	for <linux-usb@vger.kernel.org>; Tue, 8 Dec 2026 20:06:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=GhYlDrfajdwMul8bZZJxlR
	jwKuENqNSX/IGGIh2IQYw=; b=S1Ksux0NG4vkPRkWDhZXumVyGqfI34ZETu5Ihl
	GnzcN0nkIruPyGAG9E/RVcXK8vmxylIccOH7EBM/cAFMWtyMN52f7Xo1X6wu5ukP
	o5GwjDb2y3vi5msNX490Ied2UhXJOdPAYjSxSMgNEeeMK6r8Yk2P2uqCLxVWMV2c
	J8X+n0CGzie6J6iAd7wdHexD6/xCRJZyTbligm+dkUtb1/lH9C1DQye8OmwfE1qM
	7oGpz0NnbnOejgTJVjVMezyPs0wAxi0DfP6Gfc+nJ+tOzB05jiJdOiqGb+4/m3Pi
	U8xjzklbQXTCH5e/kobxD2Sw1BjrKIl2/ViUQHNOB1ITBexw==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeres81wb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Tue, 08 Dec 2026 20:06:40 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cdb8c46e240so55618a12.1
        for <linux-usb@vger.kernel.org>; Tue, 08 Dec 2026 12:06:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796760399; x=1797365199; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=GhYlDrfajdwMul8bZZJxlRjwKuENqNSX/IGGIh2IQYw=;
        b=ZB/r0ZKSCQBOgtTeqz7NbHUavq94z28Gn8ObGjB4mNyo+l55tEBB8zU0jLdH5N7orG
         TOC/JdMwnrV5X9hd98Vy+5ouuDeEszmbXmf2jMKCPeWEN+9DpXwW36t2wCRgFtaMrDR0
         q/gVFPyNu3X/GrG/iRfs6PdcHVk7XERo5wHMdMMmood75+5WDmsTLB+BFyWfvAkLWdfY
         rFtbWCKzZL5Gmq5VzGB60C8aZX3Joc460rP1u4C20mLful1XoP9bc/laEpmr3YBtBuwT
         CzFyW3IbzqKIhOX5gBbpXIkYx+ssrF/h8SKiVWV6NyxjMhibF+PMgG8eTbP1K9d8DsPp
         nISA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796760399; x=1797365199;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=GhYlDrfajdwMul8bZZJxlRjwKuENqNSX/IGGIh2IQYw=;
        b=ahnywQ6ITdkbl9EdFka3p5lNARxclmsmG8FjSnROkuslNrsbj+RyIBkVaZk4HTM33n
         9z1/vjMvWoADkiX1sC/pcgUnFaGaCXBWYvhIx9HmL8OK0eGKJcp21tVxuNBfSAScP0I+
         4C2SDLfXcw7HPhKVRkUq25dFzPvbcrOA7IV+SLHl9drWeP1Rffzejda+QlpO8jWu0kiA
         mnANQjkJgKl+U6HpquoLSPc/Hb3hlsQ1V7bvac9VR6UHHnGB2gg4VH0jv+K83gg0QHJS
         saLeJi66aoLwpYPOB4qGoBO3qr4q8/iEo5/i51ytwsMLWG89J+fkhfrcoBdjKRdMqkon
         VhzA==
X-Gm-Message-State: AB4q+uFo6GHdmLNLxR7qx8Ixdt0DvPNCOVHfdWH26oH3VM1IeNoU3sfU
	3S+Xv8E7EMlFtQ6daqcDExoYFx+StCgvwlQ+cAHdw/McBY+fK+F+zvad070kqbNcf3J830z+ELE
	29obUxCzr47dJAp3jzQ++ntr1BRhclXV8cDtjAcMHOSWQ/zSZ/CAfDOOqKbyi1tArEyXNpBY=
X-Gm-Gg: AZFdTZegFloHnOyhH8UC7hhH0IOZt+ZOiQYraCDADpRhtiyN6lwwZmb/ZPD9OZ1jqKp
	fXDK/X1kRhfhTnBr6oMzF22pIh/AKYz4afTLe5TPkHa3nT6J2nR2As9WYR7DYWXNwYlplIseWxu
	JWAVaJVxaz+KmE0QJudPanrQNFwnrPF+pdV89U4vvhELfG5flnuVM2o5AUlWugdt+3AKbPG2hgM
	FERzoHf9es1J+EXHkclbrL3JpomyV7DenrX9A4ZfuaVp1cfXnfh3aN9aC/nMKUAZpj4za9Z3+Gb
	FnnwUEK42OxOaReYCn7NvJZSx4sqvwDx29pKulrR0FmTVBNqjD0JdQRR1JV74fWiFd+IVsL42fC
	ejmf29oFayTq3bAwH/KdVmxYrTfaWeLE58Ek9vdIiv/eyanVWVsdLuTV3woYtec/LjV9fLC6htk
	uWUdq+D0X+aI/2ujoOBD91BUfFOp1/Owin7slfZMAjbaE=
X-Received: by 2002:a17:90b:548c:b0:3ab:1b1c:8a70 with SMTP id 98e67ed59e1d1-3b86f3337bcmr714062a91.38.1796760399300;
        Tue, 08 Dec 2026 12:06:39 -0800 (PST)
X-Received: by 2002:a17:90b:548c:b0:3ab:1b1c:8a70 with SMTP id 98e67ed59e1d1-3b86f3337bcmr714032a91.38.1796760398789;
        Tue, 08 Dec 2026 12:06:38 -0800 (PST)
Received: from hu-kriskura-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bd8c7c8sm5848661a91.6.2026.12.08.12.06.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 12:06:38 -0800 (PST)
From: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 01:36:29 +0530
Subject: [PATCH] usb: dwc3: host: fix props[] overflow to accommodate
 skip-phy-init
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
Message-Id: <20261209-dwc3-host-index-fix-v1-1-0dbd5b53fd94@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAERjGGsC/yXMQQqDMBCF4avIrB2YRCroVcSFSUYdF1EythXEu
 xvb5ffg/ScoJ2GFtjgh8UdU1phhygL8PMSJUUI2WLK1sdRg+PoK51V3lBj4wFEOdC9ryJAjV42
 Qn1viPP+qXf+3vt3Cfn9ScF03nKNIaXcAAAA=
X-Change-ID: 20261209-dwc3-host-index-fix-b521010b0b3f
To: Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org,
        Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796760396; l=1355;
 i=krishna.kurapati@oss.qualcomm.com; s=20260707; h=from:subject:message-id;
 bh=9515Q/WjJ1I78FX0f9vUhoAd3I+6qqp3bNORxd7G52c=;
 b=0NHOl3CNTwzh5sLwx33MADYi3Pl/DrCOIoUnDcyQt/3RKg8csSfTvn447ydlvuUTQSdB1ub+r
 8k5r8k3jc5jAxjJDNDo3ywY+I5v3ogHBNwmk3DCQVeu4taCBPxpHm3k
X-Developer-Key: i=krishna.kurapati@oss.qualcomm.com; a=ed25519;
 pk=6PmiuwGCdov3wRO+bdmRlRxRtmJyDKz3ED57LLPVgds=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA3MyBTYWx0ZWRfX/L+nA7pc484w
 oskiLlM/KeN9Wa/1Vy4ChgwOnL+fS21Vf7ZgUM/I9Mww3DoX2C3V7KUqDX7y6tzV66NnnQEi7lb
 rlHHnCAMLc3P0kO4PZBFdSKr+EVlcnE=
X-Proofpoint-ORIG-GUID: KK6XmKTfyJuL2FzJgYlmOrgUSX2Xo5aO
X-Authority-Analysis: v=2.4 cv=brvZl0ai c=1 sm=1 tr=0 ts=6b186350 cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=nVizLuc9wqFEzCI8nAgA:9 a=QEXdDO2ut3YA:10
 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA3MyBTYWx0ZWRfXz8oy+lJxLmgp
 3DVObSlzebk1yfFn9Qsj9w6vwSsN8QU29DkRpK+eCzq95+geysSihwbzqvCx3tZ/NaWEZ3o+CK5
 6ja4ssGAMGCJKBxam1coxNHBnt04IwlooM4/4LNwj3fyxSy+YCUiBbT1ftbN7fgdUtPpGWCmabT
 vXXmH8cEvcUFAVPg3soNzM1GeCrLrg772zOywhoGeUp0mNzM0vce/QjkC17SkeaBxFpucpIss1R
 zAiEvesoeB7RLwFkacYXmVgBTy+qsW4hc7pKzVG6YVDbckdPVBtLZF8Dch0LUdVftcYllm+WIHK
 Vg7K+chShnrOayBbvTCMWr0sFxhv/jmIdlEVnLSJ/nwIlbFotnsKqirZzvyhtvwEfHUuOsKI5Xj
 2QhR2B8SsMdft8OUlm5xlnV+tWEPq4fvXr6y6S/cnxZYjcIDjCSLZpfKdPH3BfOfynkBjoTQPeA
 Ptt97QzPQ22nfnR83EA==
X-Proofpoint-GUID: KK6XmKTfyJuL2FzJgYlmOrgUSX2Xo5aO
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_03,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 phishscore=0 priorityscore=1501
 lowpriorityscore=0 bulkscore=0 impostorscore=0 adultscore=0 spamscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080073

props[] is sized for exactly the number of properties dwc3_host_init()
can populate, leaving no slot for the NULL terminator property_entries_dup
requires when usb3_lpm_capable, usb2_lpm_disable, and the <=3.00a PED quirk
are all true. While adding skip-phy-init property in [1], the props size
wasn't incremented. Fix this by increasing the number of property entries
from 7 to 8.

[1]: https://lore.kernel.org/all/20260914-xhci-skip-phy-init-v1-1-9c46b31a5a39@oss.qualcomm.com/

Fixes: faa15cd73bf1 ("usb: dwc3: qcom: Add support to skip phy management by USB core")
Signed-off-by: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
---
 drivers/usb/dwc3/host.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/usb/dwc3/host.c b/drivers/usb/dwc3/host.c
index 2c6a7eee4072..c47a8ed80785 100644
--- a/drivers/usb/dwc3/host.c
+++ b/drivers/usb/dwc3/host.c
@@ -139,7 +139,7 @@ static int dwc3_host_get_irq(struct dwc3 *dwc)
 
 int dwc3_host_init(struct dwc3 *dwc)
 {
-	struct property_entry	props[7];
+	struct property_entry	props[8];
 	struct platform_device	*xhci;
 	int			ret, irq;
 	int			prop_idx = 0;

---
base-commit: d6ed2c3c5bb60dc173b2edf38044695b6aefedd2
change-id: 20261209-dwc3-host-index-fix-b521010b0b3f

Best regards,
--  
Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>

