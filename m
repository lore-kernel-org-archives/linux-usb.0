Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798451959;
	b=nRBccFNTxlUONrUeqcR3c9rKG4D2Il6My+UVmAr1DoenA9+lFPkN9Is6ehw3+srRyeyD
	 qdqgm5Cw+y2aA3dlSAOxMpFRXmh4mcs+ILE2vYUDbJfMzg8QmfU5Tqy9oPlzkt5zysm/u
	 E7MjiYPS5tTyOk+m8E0BDeD+3V+73gzfayLijEGqMu/GD7dPD0GfHZJ3g25GIPrFIr/iH
	 usouXS0Fe0ofdZAEh6qi303LRiKejHyE29Mc2OzcR0L8KGJgR218Jp459b6YyGKBrL7D/
	 DXLyIh9VJMy739Vjsg24kj/w5J5W85n0dI81U7qO11MrV9RJ1fyLXZOHnWKfKMB8IUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798451959;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=zrM1U2taqMVUI8RXgX4jd4MTXimI3Qm00ld+rrTKQmM=;
	b=zJcMox2h3L7Zy9RuK07QCDc6vuhugyTC8cf7sioXXZLDr2cavCkAg9I7+AIoHCgiBat4
	 uGptkawxKrIEQiPt5xiMK9bdBp9XV1E5spp7iO182yowrViut6iB6Qq6lJf65k75c483D
	 GEmdKbsCsZyyWAskq6lSA/kXBEdb7sVt9erqdPWFCd9unF8yakaBFsrUrAsr318lfbWh7
	 66hbW7pJZIkSmsRatiQWdFMGv2fT2J3J39E56hhRLIsDkUhNQAOOAyZL0Wh7skIUAPpAU
	 3ibF2e1oC80R/1h1Y8B3eBb/ulolwQUs2vM/JgnIgPmljlxj5LYjdRA0lb7aRYx07Rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mIJ9YWGT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=f681AsbB;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21926606A685
	for <linux-usb@vger.kernel.org>; Mon, 28 Dec 2026 09:59:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21926606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mIJ9YWGT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=f681AsbB
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS7pR0P3597179
	for <linux-usb@vger.kernel.org>; Mon, 28 Dec 2026 09:59:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=zrM1U2taqMVUI8RXgX4jd4
	MTXimI3Qm00ld+rrTKQmM=; b=mIJ9YWGTSr0yUq7mXgSHc2T8rpBZbCD4jOYocv
	HTfYGTTvInDqmNfahBxn01+nDS8Dmd85xsWX0mUd5u1tif/oiSU2Y+YaUTx3Cr+l
	fDftd5oxbyQDSVgmTi67EONz2w61ZLyrJv8wPJb9U4Ff645xYGN1tqElnpzdgufC
	MZRbGzbOrR1oDpKy0AbYuo8YwxzkNPSsaWxJFg0gjYdvhLkBshIlhZGPoeFqKlrk
	e6ugTYONrZB4L6sYcf8GytCXjGUSG9pw6ijW9QGMCgpM3vQ5ufHqYeJds94D6rjD
	qVh2m+d7c1qP9EDBtpPO4kf5D/peVKImQF5RTSAkLAm6julQ==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt4k6cvtc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Mon, 28 Dec 2026 09:59:17 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3bc73849f6fso1072972a91.3
        for <linux-usb@vger.kernel.org>; Mon, 28 Dec 2026 01:59:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798451957; x=1799056757; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=zrM1U2taqMVUI8RXgX4jd4MTXimI3Qm00ld+rrTKQmM=;
        b=f681AsbB4rtwsz8pYYjH+rWIaKHKmxBMNh4bHqTltYhl10moMsT+UVH6xDXRxapXCs
         uiQir1AAL/g/UbMiG/ku2WW2l56A3Qi6wyM9L95o0JjbxvojVizzuc3GVAV/JHruHUKD
         UzZvrYrLpLrPO2KLjxQ/SysMlYtsjVh1vY1ub8IzoiLUtIPDdQFB6CKchGut6b3Zn4js
         Vu7vE6gi5aZTC0HCvkAfiOo2oVX7/Y1o+orM2BVP6f4rvY5ylzWy3/fL6bUj3cUQCZ/p
         PeIssD4MBsAk1lUMeaYGzxkXOH/xsIbTR6sRWgETGPOqHxa1q/XM2MGShA4VYo3vhUy6
         39Gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798451957; x=1799056757;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=zrM1U2taqMVUI8RXgX4jd4MTXimI3Qm00ld+rrTKQmM=;
        b=jl6qKPg2boCq4bm00ApufV1W/MRAvIMd2mQLJWqWaHZJM5uC2N/ke3YFlxHbhWz8Jb
         w9HAwNSFhZwoVHHFvwelCh68l64cXBkQ/vXGAh/tvZPmEbguOgYwJSRde+AABHY89Bh+
         da+LPA4PTS65jKgSTrv5EJ5q2AvmRkHQEVI84Jrv5PiLwALyik+QgQpcMlT8sVM+2Kju
         AcNs2qvZSfj78Ebu+iLMCaMWjWweXViTO+7RqeAhHJHy76YN5KdbUrE1QldvLN+oosGD
         0VcL9QIyVEK58s0EGSCyEAT+Yky/3ZxMNBrd5EatyvUWESBIFpjcDFOFiGAawNRnfsab
         duZA==
X-Forwarded-Encrypted: i=1; AL+hErHIsY9FiaXyqa9klQmruXExvde3RrBqE1/Pzlz7FxBu4pU4v9YT3ChH7loinRk+AlSF1s5fefTtDuo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEqdQQC8LymA6i2Q9wKoB+IIDRwR536FYm4/3XyyHZucclqEJAu
	evCX9taGwcqeBWhzpQf79/qA+aK+I9P60QyWOHdh4qDYK1D34Rr+Jnue/gXShZ7RzMjqV6v3C2w
	zGLGKmSwLbodD88bsjqj5MZU16o/UaoXiqB8Q5WIjJUSm1KP7uymV46O9RmQVuA==
X-Gm-Gg: AZFdTZdc+dKH1cBqIEmEKCvnKYidtcBLRpV9FDHkN7IvmjydUSWnhfWZrVabN1qsOz4
	JhVwtZHCufxDM20363aos8NjzfQA3WpTMeoEpCqdoYjIO67Qp5iYiu+v+Fcz20DYugv57djeJ4d
	DyDtkzIx7yznhoVu/lD7o/zP3dAlwNTuibsZyOcFEbZbQCFD74HJYdQ9+EQ8g7pJ2bken6mXUqs
	bbrv0aIAoFGbIzxhyREMG4ticL5wBMfCzhqq3XZbIkGqgra2W+qazVBj2ie30UrJG3zzLubTNUu
	EPsnC9ib+LiSCvQdG4LiaLdse6rcXsG1+KYrBxkeEYNJzn05wceZMleoexCgOseAtxMUmCvtEIJ
	14UFsTJ4Vn8Kz/Tp5h7VkaYEBFW0RoKg638llspAjZaC7D7X6TdF3yN8OkDFGmC3GZByrV/LBie
	iQGC0/tJhUGg87dg==
X-Received: by 2002:a17:90a:b104:b0:3b1:7329:a127 with SMTP id 98e67ed59e1d1-3bbbb48b5eemr11002581a91.20.1798451956856;
        Mon, 28 Dec 2026 01:59:16 -0800 (PST)
X-Received: by 2002:a17:90a:b104:b0:3b1:7329:a127 with SMTP id 98e67ed59e1d1-3bbbb48b5eemr11002572a91.20.1798451956274;
        Mon, 28 Dec 2026 01:59:16 -0800 (PST)
Received: from hu-kotarake-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6848067asm23002004a91.4.2026.12.28.01.59.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 01:59:15 -0800 (PST)
From: Rakesh Kota <rakesh.kota@oss.qualcomm.com>
Subject: [PATCH 0/3] usb: typec: Add wakeup support for pmic-typec
Date: Mon, 28 Dec 2026 15:29:00 +0530
Message-Id: <20261228-add_wakeup_support_pmic_typec-v1-0-620b971aa401@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAOQyMmsC/yXMSwrCMBAA0KuUWRtoUmitVxEJYzLqKLZDJvFD6
 d2Nunybt4BSYlLYNQskerDyPFXYTQPhgtOZDMdqcK3rrbODwRj9E29UxGsRmVP2cufg81somO3
 Q2tBj58YRoR6S6MSv378//K3leKWQvyms6wdgF+ILgQAAAA==
X-Change-ID: 20261217-add_wakeup_support_pmic_typec-8701c6a3299a
To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Heikki Krogerus <heikki.krogerus@linux.intel.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-usb@vger.kernel.org,
        devicetree@vger.kernel.org,
        Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>,
        Rakesh Kota <rakesh.kota@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798451951; l=1686;
 i=rakesh.kota@oss.qualcomm.com; s=20250919; h=from:subject:message-id;
 bh=o7tOEUodn7QpIRgkIBVzRonmOAaw65ITmK8riX33PIE=;
 b=uNMF+MK5C/PRhehPaAwpQnPAKBS0uaxbk92SilvgOS/D1XgDg7vmn0tNwtp47e58RWbfiaV0m
 MYLC4b7SnyUDORJc8KL9jBetqm6VA/8qGKmP5Ixf8evtuUNEtEUIW2c
X-Developer-Key: i=rakesh.kota@oss.qualcomm.com; a=ed25519;
 pk=dFhv9yPC8egZglsSLDMls08cOvZKZkG6QQn1a/ofwNU=
X-Proofpoint-ORIG-GUID: 8hgXuDn9FzkMaCb9Wz9LZj5desB5IBIm
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAzOCBTYWx0ZWRfXyz0/jxhsWNHl
 n4Wa+o8lQYRg91/omcwXKU/pI/LMDjmxJSi4iedjFIkrh7lhXaZKziiFvZaXUdM7hIb0x1VBXTG
 SZG+lJX/7NXym6QDNjdel5K8vBrPBcI=
X-Proofpoint-GUID: 8hgXuDn9FzkMaCb9Wz9LZj5desB5IBIm
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAzOCBTYWx0ZWRfX/KPuo3FIIRcZ
 unyh6E4wczrJi46MHU3afnSDogNcs7vAr8yzWLbPZGVPSjNoxWIHUU9RUkj5qxK7LwvIBeLyp/+
 rLzcUWlj3T3Ce1qCfEGH+3WrK0WenyjHyEj8e72yRKmYh+isdjjA46tabS37VwwG6nLeoRawwQv
 OQAqc2Q6k0T9gAB9Nswn+leTzBqLR00hUM0O4NBShCvo0p+ZRfLMUmrjno+hR7TS2IB9J5+nkoI
 +hp3wD1j7l5erpuhwiDU9+mXDiBHd01HyR3WBqpVSt+wasl4cJV3jFHIYJfCilD63gIzVrEp9Zx
 4+hYEuiSekHSMYuziC7btwos5R0rpyRi3MatfK9KWD/CtQfKRJXeQQxaxpH8Gpj8P/lLzyzu5UE
 sKAA7M/R9vLkgsxca/GI9d1sZ6dMyjthxNDuS1O5rglLCRi2lAc+t44e7bztV4mue0vir4B5yn5
 sHsZVLCIEr3bvuKyx4A==
X-Authority-Analysis: v=2.4 cv=Nu9E4MdJ c=1 sm=1 tr=0 ts=6b3232f5 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=5DQnSytGUZgGUODXr0oA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 spamscore=0 adultscore=0 phishscore=0
 impostorscore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1011 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612280038

This series adds support for waking the system from suspend (s2idle)
on USB Type-C VBUS and cable attach/detach events.

Currently, the Type-C port IRQs on Qualcomm PMICs (vbus-change,
cc-state-change, attach-detach, etc.) are requested but never marked
as wakeup sources, so connecting or disconnecting USB cannot wake the
system from suspend.

This series fixes that by adding a "wakeup-source" devicetree
property for the Type-C port binding, wiring up
device_init_wakeup()/enable_irq_wake() in the pmic-typec driver so
the port IRQs act as wakeup sources when the property is present,
and enabling the property on the Shikra CQS EVK board so the board
can wake on Type-C events.

Signed-off-by: Rakesh Kota <rakesh.kota@oss.qualcomm.com>
---
Rakesh Kota (3):
      dt-bindings: usb: qcom,pmic-typec: document wakeup-source property
      usb: typec: qcom-pmic-typec: support waking system from USB events
      arm64: dts: qcom: shikra: mark Type-C port as wakeup source

 .../devicetree/bindings/usb/qcom,pmic-typec.yaml   |  5 ++++
 arch/arm64/boot/dts/qcom/shikra-cqm-evk.dts        |  4 +++
 arch/arm64/boot/dts/qcom/shikra-cqs-evk.dts        |  4 +++
 drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.c      | 18 ++++++++++++
 drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.h      |  2 ++
 drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c | 32 ++++++++++++++++++++++
 drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.h |  3 ++
 7 files changed, 68 insertions(+)
---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261217-add_wakeup_support_pmic_typec-8701c6a3299a

Best regards,
--  
Rakesh Kota <rakesh.kota@oss.qualcomm.com>

