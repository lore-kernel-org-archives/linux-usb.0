Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797321012;
	b=bVUaADNbtEHEdTNXzGYAZzM6LCdMWFSRgZr0mAm3oBAaQKpkwKH2cZDYPk0a/mfVXQWE
	 LBhGNKS0U+lbh/coOJt5uMonD6a1IfDDTMpV7AMmAotMEqtNxnlWWldGGIX0Vt8gen+/y
	 WQN9ef4FB3uGc76qyYgbF6yWQ0uOeSxHncrf4bWq3MJiH6nF+Lm949ziSpGAaA4GQGxER
	 Asy4QzotYW4u8DDd/BbjVN02hF1x5W8XskeQYnfcJ+DQY+kLlowdLe6fHVjz6R3gIR+Yq
	 cK6PKZYb8n+rbYtpvG2N/edQw0zCLsqS0PL5clKntqontO8y+lSm1qTbBJzbunXCc5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797321012;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=bU7RCHMA+smlRObWtcrDOjk2pD8+t+1+TewvYQAQGpY=;
	b=kjIx4wTPX7FPHE51Ah9UqoT2KiStUHs903OKYWnfg1qE+Hacak5imWfQZr/5ixgSed/J
	 H1ajUQR4lEIB2rABAFBDn9pB/Z5v0D+kZwSk7o7QmC6UOSytHQdoYF601hbCYLRiKxKTl
	 0P1HsDX1M6XRM9SA2euLcZouGGSeHtR7zj7yEY/y/Nx/KXtB3Cmg9blZcq0tEGlYMJsVo
	 j2ALQ5SpOOXgV8nMBlEZT5eHqH75L4bVwkZ2xOtXsfnPKnnr/Mj3t5uuGip9ZkKZ3iFD+
	 u1qPHh3vU2WQhlgOqChi32I4NTs7CsA8TVtzPFHYn08h/kaQohwLbJSQ2Q+pfkLlJ5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bHqyJ8Zz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y1lWoCJp;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B23D606A322
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 07:50:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B23D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bHqyJ8Zz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y1lWoCJp
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF6nEK81748469
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 07:50:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=bU7RCHMA+smlRObWtcrDOj
	k2pD8+t+1+TewvYQAQGpY=; b=bHqyJ8Zz/s9lKas6k1WMockg36/9X4/Rug2wUG
	zg+WQ7O+dGC+//MAMVzve7CWH1wPVcgirJSKdeSb0ChKRjVakmLFx15dhcj0UW10
	xELRk6gwN9ojwsjrjv4z3b75sSv26dwGuQnZJTV3pUH+Sg4lfjbFy/GyrmC88tdr
	GKLR1TP9bUoo7JlkbHtVOWK9/ueZW7zDGLKwfmI4J7RDjOeDcKlumQeHeIAvOC2d
	NunPKFXqarXlR3OWRKOqAiLTMVBG22F81VNwrI6EL1PvQ0VCK2klORIRnQPuMcAs
	pK2+f0Dv68cob5wLKXhzU1En7LkAlH+Ue8R+f8o91WDOPbiQ==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk0ma0769-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 07:50:10 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55dbf67a45dso5146151cf.2
        for <linux-usb@vger.kernel.org>; Mon, 14 Dec 2026 23:50:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797321010; x=1797925810; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=bU7RCHMA+smlRObWtcrDOjk2pD8+t+1+TewvYQAQGpY=;
        b=Y1lWoCJpflas5h84Yep9j9/8bzxx2a9LAYfoiWPvwJo7Z8wnRWtszxfC7c5zave3E9
         b03/BJ+VbV6awPXMlbmlBmPw6SpJQjDSfqwFc2YXCcbA/Wn06M52Bjaa7vbL5cUezyfd
         qpdppgkobKjVhX0g/9M2t6BeMd7P/2t+QLX5/OZgNVYcwnNos8Cb7jeu9+MqUYomyDmB
         WXg9gI1piHRxGpPuNsYH5X1KSBHEeobofWD5vOwHGH4cruXoQeCS7/QmAavZdw5Uxb6g
         voseLIVlG0xNgGPsATdky7Fs3UkQtL0EFtHp1xa+RqgP8frrRMlaGElC3CuU24y2+vdL
         1nUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797321010; x=1797925810;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=bU7RCHMA+smlRObWtcrDOjk2pD8+t+1+TewvYQAQGpY=;
        b=l+iKwNthsNlZta8jGzKJTqGVn/YTkIuLz3CV7yFewgTcB+wJYrGoCk3Wb9k50J+G1j
         3ktIigsb/N9eWPsT2/y21YpWHIjp6juNexKPkgrBgAGeD/hFE7dw3y2sdLfyXhnj/2l5
         6ksAkBareD69jaMYZMfyx0Gs3fwUAAY1GZpZSwBwyxcGWqsT4eteoHT7reyUjuXNJZ/c
         eNmPp9WSdkTI0TXo7Bd+crW7vkAIHMwO4z1ccRo9jB220XcFNBvqeeva0puxN57X/FVY
         dX7bitRMNGWBevxD+CsA5CmJklEuzh0x6zEklvd3GufDwfgAf9xK+2En4RCXS+e+Gvbg
         UBbg==
X-Forwarded-Encrypted: i=1; AL+hErHcy8qoyiJpZ7M3pCq0X/uXif+/81al8onxWF+9puZLa82ZVWG7HVhw4lhUkX65//3DcEfd8ySPJH0=@vger.kernel.org
X-Gm-Message-State: APuU4Z/V3Zdnx4SYy+Ies5HXYqQrLQCTaxTUeAhHOw6/wfCMV5KAheA5
	vOPN7XTN67zrV1ObzLwrhNFv/XzOKj7flrlXlUqBvcpPJufYKHm7XwL1+ec/TpX90VA7/kwF7nR
	qF/0i5NRitNbQLw/cs2lv73PCIeblX3abzFHJmf86eGJAd5ucKMe3rd+eGrlxFHk=
X-Gm-Gg: AZFdTZf0w9XZ+O0p9VEjUBKeKmcEdrOjZehgmnoRaWF4Yxk0mBVeu16o2K6Fas3ZvCi
	lbQmtzqoDqNS903ITCRVQBEd3loab4zUkaZwXj2mFDKU/GbASP8xtTtChDgDXe2pdtNvCQ8aTSo
	bx0MliOXTzosKHb4OnTUHAoPRj8Cu6X7LHumvK9gzlCye1gkY6KXBmyRoHCxAihWrWq3zdxD2Va
	FcrdqSTWtd6KNEraTHBw27sk1c+j0vQJtcDzsB3McHATl4fJzMuBAmU9zs8yM++3NvdO9RyooDJ
	wJqx6lw3oQiODRmeKaI4Fpfn1iI434vXyyRoJ2BiuOnHAjv2hUScLTjfMc708oGu4iRGsX7uSXR
	2xA2pzmuJdJkLI1vthjAFftfNJ7hTgWpBuOMPL1AwAjDFbLo4PakCWWEpt/w1OoXSY6nrEBpFCk
	uyUjLlxYEls3amIOWubhlGSoCLU9pK73IaDezPWhDhsHTES2GhWE/CkJARSlu4qe6HMqjrVyEU
X-Received: by 2002:a05:622b:28e:10b0:560:29f8:d8aa with SMTP id d75a77b69052e-56029f8dba5mr43829161cf.7.1797321010190;
        Mon, 14 Dec 2026 23:50:10 -0800 (PST)
X-Received: by 2002:a05:622b:28e:10b0:560:29f8:d8aa with SMTP id d75a77b69052e-56029f8dba5mr43828781cf.7.1797321009543;
        Mon, 14 Dec 2026 23:50:09 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54040defdsm258037e87.63.2026.12.14.23.50.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 23:50:08 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 09:50:04 +0200
Subject: [PATCH] arm64: defconfig: enable the AX88179 USB Ethernet driver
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
Message-Id: <20261215-defconfig-ax88179-v1-1-9c1a2dd16f32@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIACvxIGsC/yXMQQ6DIBBA0auYWZekQ6Jgr2K6QJih0wU2oMbEe
 HfRLt/i/x0KZaECr2aHTKsUmVIFPhrwH5ciKQnVoJ+6Q42tCsR+SixRuc1aNL1ybHQwHfbBM9T
 ul4llu5/D+++yjF/y8zWC4zgBsy7NNHUAAAA=
X-Change-ID: 20261215-defconfig-ax88179-af72d7619dcf
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>
Cc: Birger Koblitz <mail@birger-koblitz.de>, netdev@vger.kernel.org,
        linux-usb@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1534;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=F0n8Z1l+Pzx5nMERAKMYp6drDbOYVuBOQT5DNDLN18A=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIPEsr26jq3F5Ah0zRKWPQef1yQZE0wtAbOK2j
 +8KjRlkKlyJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayDxLAAKCRCLPIo+Aiko
 1QwWB/0TNu/hmhuKqnq+HBX6B6K/6zJZh70sON3MzqhyozlEOCO8Ed8ytoZabPgWOy1ayw4RW6b
 oIGsQZdJHZlRaXdDoSYWnE8fp2Rc/GDfBjlZkn4iemWEfW6WYV7u1v+JVc+A3/cXl7uCpRUCGS6
 9q9onuFez6IEIgOJtACOviZI1xjPTfkuf4BLpS93Bb/zMHjhMMmRagECA+qswLJrcMXziltlQ1v
 Lp7GNfkFgmnSEmdXRjPvGFWyv2C9eelwdPIQI0GKnEqIRUyo/aMEaPSxQlU4BuzmVr13rm8qaZK
 tfn9nSy2YRuQzfIpJJkAquDZQEV/gf2J7Zs3fAsKJaKdtfIc
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzMCBTYWx0ZWRfX5V390x3ZOw9a
 PEk+pwbAzPkIbWwKnF/YWemBgBo43TP3dUpg9us3l9ZKzWHEWRieNyBhg51xBQ0F35wYF/joq7B
 IcpPc/m9UbjCQvFeEvMoGFcyHPHc4lg=
X-Proofpoint-GUID: IDPiqL4aAaB0KnA8KYdArEZ8zurbSb0L
X-Authority-Analysis: v=2.4 cv=Qu/LTlyd c=1 sm=1 tr=0 ts=6b20f133 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=Jnh9U5QVQdmLfLD_xj8A:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzMCBTYWx0ZWRfX5Tycl/MWVK99
 poIufJYYQ+tJaoSsng+xtNaHEXXDOvowi4SzEGOEIKWNSScaAz0z/uCpOnxsUL0d2fEPksBkGup
 S4oC5+uqkfZza6LT1nA5pSDnLdTKQLs8Vz/VcGSMu/w5j2aXHQP6SNCjhjM6UJbDSUNdnOhHnWG
 Hffh4kLsc/5HCsJRtwOpsxVlTaGu40esQWvW3lWk6mmqX5w4WV/Kssnn10qixKmzBQ+MecFqbel
 qXdoH7vlFjErgEcEmCjN5mqZuzUx1jReHMe8TufgYcPi9TPnBdMyR9wauY/QA4RX+ToXCqlf71g
 Z31nnVNZuQcit6Sm93hq4hq0VKhxnUbbm7B3Z9EqSVnWpDWopphmicxF9vr4/uGmiDEa+LZjQPs
 5dLrSHnGIHfYG/vsRegyDmxo/c8SqdlROb3XM2ff4r3M+ofEvbP0t1kSTC08LxigmrEkQgS/K/F
 xF4eEhRlSI03OFgH1xg==
X-Proofpoint-ORIG-GUID: IDPiqL4aAaB0KnA8KYdArEZ8zurbSb0L
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 suspectscore=0 malwarescore=0 priorityscore=1501
 adultscore=0 impostorscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150030

The driver used to be built because its option was enabled by default. In
net-next the option was renamed, and the default was dropped on purpose [1].

Enable it, as the Ethernet adapters of Qualcomm RB1, RB2 and RB3 need it.

[1] https://lore.kernel.org/20261113190535.0e74cbb7@kernel.org/

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
The option that the patch enables, CONFIG_USB_NET_AX88179, exists only
in net-next for now: commit d7e3ce733ae3 ("ax88179_178a: Update driver
name and information") renamed CONFIG_USB_NET_AX88179_178A and dropped
its default y. Merged through arm64/soc, the patch would enable an
option that doesn't exist yet, and arm64 defconfig builds of net-next
would lose the driver until both trees meet.

It might be simpler to merge it through net-next together with the
rename, with an ack from the arm64/soc side.
---
 arch/arm64/configs/defconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
index b1d57aa26cff..e4e5bfb804f7 100644
--- a/arch/arm64/configs/defconfig
+++ b/arch/arm64/configs/defconfig
@@ -495,6 +495,7 @@ CONFIG_USB_RTL8150=m
 CONFIG_USB_RTL8152=m
 CONFIG_USB_LAN78XX=m
 CONFIG_USB_USBNET=m
+CONFIG_USB_NET_AX88179=m
 CONFIG_USB_NET_DM9601=m
 CONFIG_USB_NET_SR9800=m
 CONFIG_USB_NET_SMSC75XX=m

---
base-commit: 18bc3012f24ca15c0650f707cbaf55e49d3d64f8
change-id: 20261215-defconfig-ax88179-af72d7619dcf

Best regards,
--  
With best wishes
Dmitry

