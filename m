Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797263026;
	b=OnSVRyh8rRmmYWLDeMB24+4PP1pkvRA2XdgoaW8Mx1B3Pid7+mNpc7T3IrHJUgtKNGlf
	 t+2LgAr+4mWSZMpH+61N5uJLekLRhSZRgGeKx/ml2oXZzsRf7bYpOwsFx01qPIc/3DDCh
	 RvHYryNZAWkV+FPIzAf3+cMjxSfkaWF5lP64tDi6rGXGecWfIkKArVu9D5q/H6LTa2bjk
	 Fw2rMvMrm3qi1Ee3VnF2l7HkitfZ9y/SLNy/a/glYnh80CUYjkbm+FCXGyohhgFQy7Rb+
	 OeyWpoTjoCUDfZXHYIwnBgyKXjO61wtW3mxe3Ls2rzmiQRYu/SR+x9gTTr6gf1FNttA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797263026;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=A+/3UqgjR2SBTe5WWFmoIJp0acWVV7/O/RypnFDhA+o=;
	b=uJIuRCrs2HUMOUXL4wOjqqNJuKpMF4YF2tGvDhE/ofeUnphwUkztMNABCPDIIk8N1dv+
	 qqbkNt7ni6VHp0u36l1DwzNdyUgvtUuvPgGI8abp0LY1pGdEKdV5XYs8ISnmSgCTt/+z5
	 fmGAnP/lpBhaCjr1ikF4A0liLZIvQX2jFB/NOFoibTt4whcg4Y4YtWKXN/JEBDnQi9D0L
	 Nj8B/Cswzzt4NQKKZZTqUnrhPS21nfBitx26G4LwIDC2GB7/VKTO3AvjHX/acEQojBQ2d
	 eCb10EOiFLk9peuyRUWOqRBuxu9EgbWojip/4Hp55EoQg3ZP2JHc+c4QXqd5YumKBkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gVWKWncP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UtCKnXXT;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B94A606A32C
	for <linux-usb@vger.kernel.org>; Mon, 14 Dec 2026 15:43:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B94A606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gVWKWncP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UtCKnXXT
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDk9xU3114182
	for <linux-usb@vger.kernel.org>; Mon, 14 Dec 2026 15:43:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=A+/3UqgjR2SBTe5WWFmoIJ
	p0acWVV7/O/RypnFDhA+o=; b=gVWKWncPMeq30pqbr5et6RpH0kvkumAjz/R8n/
	twgnM2GWwOktsqdl9b5a8An+XFoOtkTsQgVc1A5a1PeOx8wc/W+m9QuGAWgjX2r/
	uD/0YfUdtuwyUsCF0MlnYY8zHOukNzORPD3ac6lLHBuhFUruEm1B9vWutoju3A7y
	QRapn+DbCgkVK22kAmQ6GovVsiUtcYC1ZFZdWa01L+TXTpkxpx13WqYVSdSx8Di2
	O1y+as016WfQ/sXgjCuslRybVicsSUqVSMa0BKgJqdriqmC0kT1e5TbksuA5Y2wE
	BkridtlmWxWBIAn7EQrUCc6dCKLfDoUUj2tR9M1kRVmo/e3A==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjgtfgpyt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Mon, 14 Dec 2026 15:43:45 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7db3623d63cso337337137.1
        for <linux-usb@vger.kernel.org>; Mon, 14 Dec 2026 07:43:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797263024; x=1797867824; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=A+/3UqgjR2SBTe5WWFmoIJp0acWVV7/O/RypnFDhA+o=;
        b=UtCKnXXTaBawcY1ehYDPXOs4BTwaxNQ9E47robMmoi/hpem+2lXLcHNDwVM/107CWl
         jTFT6npE3j/veWUdX0NMg+PvWwRlXhorFgEntDO/xw2oroUd6R7iwWFTyVAc4k4ZNTXR
         sZ5xYSqOT4kDT8D8IibKrWE+VzPRXfRa9SqbkJU0rtYtIZTBGA3lYkI3101BijjbWfS4
         X3mnZVziaV47dzYICMi/zB83YW+L4mCdrr75m5dfLQbfW8CE0qCoWUpo1WuFwr3hy5y9
         z9UhbKQcegSXat3j21zYyGZSk+CspVoDZ4wBEUMK8URRIEbwI3SJM9XNBPRsMv4LZ1+/
         2XrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797263024; x=1797867824;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=A+/3UqgjR2SBTe5WWFmoIJp0acWVV7/O/RypnFDhA+o=;
        b=UXhOTXMDuqB0dPAklz1xJ8aTBddO1N+gOTAOb73arfPQ1rlKc2XFaW2UO2FlAa3zQ1
         bh40Y083fYikc4Mhv4zH+eI8izBCVSCAnO4Uy2/l0t4ihwxDlPQQWTqZyQWTDx1FOpk7
         uR96hMvjv416KXmE36XwBIiIYujo+Sg8j+JZNV4EKv8aP/saWg6VU9hoOFyh/MnxAwQ6
         Uh7+XKcFO4R70nbJ9JQIUi06aLR5lzqCcPl9FRaVtqpJUagRcEl9VbKxpSPYRc/4L0pk
         u/zNHyFIKoaBFok2/8RYl7uYYRc2o18e47coNOfCzg1yqjSXiOUubeJetEG4Ll91PCCq
         cfHw==
X-Gm-Message-State: AB4q+uGNiIW4nM8NaZWhHqnC5+fVABfCH18luff2GA6QxavBGBx0KPYr
	CuuyRg6M0MaALMFpFY6ciGwEPak+YT6BBt+Cx49spdvSowjkQU0F5N9iOfSCB5r90PXvX+6/6dx
	NiOfRrHnlfGb4AWWB4My9Ow4e+tAqN94VgjDrUQlmoir6Dah2PKZkZrobqx0Rxyo=
X-Gm-Gg: AZFdTZfTKUi5bh4BamilGqx1GWo9K6rfFpdlr5Gad/Zsw5IXNbU60uxlpsPUAxZXDmV
	h0wlxyFAKL4yxGr7jaEAUMowat2dcbj30FQd67nzbLzFHE3fIzAXCGEx9AoffHBViIoFV8p/uWH
	NiYyG5ji42ifAEOERn1hEgpS+XEom4awpvHJOGeoDIhLtanew581ZU5w/v+TQD3luLtVsE9A7mR
	ZjtYlry7GoJ4jAJxRzfS8miyUtJ2kBZ/5l93w4KtmImoWbemdPwCKMXWwfS/FgU47pZdpuOz/gc
	5m8ynTMEMKboHWLGEWIf9C4H5HdhdQfT6b1g6k0S9CJixuEdZC2dSsytHP/ypyDQ9ccY0ieEEKS
	3bn51wLo+NfLJ1gjEOWRpTSu29NNkrW6TPT2Wd31wGun85zHj0XN6zdiNcUQ82xNS4PAWTStjzP
	41Bg6lt2y8cDSGFrwfeGfMAHrzUG9pm8Zl7z8wzis+n8fiZkmae6tqZntvqWa/B06b3r08PthhW
	Q==
X-Received: by 2002:a05:6102:61cf:20b0:7db:94a5:9bce with SMTP id ada2fe7eead31-7db94a59c0fmr1474434137.17.1797263024285;
        Mon, 14 Dec 2026 07:43:44 -0800 (PST)
X-Received: by 2002:a05:6102:61cf:20b0:7db:94a5:9bce with SMTP id ada2fe7eead31-7db94a59c0fmr1474418137.17.1797263023708;
        Mon, 14 Dec 2026 07:43:43 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64cc9cbc9sm10801479f8f.37.2026.12.14.07.43.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:43:42 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH 0/2] dt-bindings: usb: document the Seca DWC3 and the
 Type-C PD controllers
Date: Mon, 14 Dec 2026 16:43:38 +0100
Message-Id: <20261214-seca-usb-v1-0-f96855d06256@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAKoOIGsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0MT3eLU5ETd0uIk3SRTw6QkkxSLFCPDZCWg8oKi1LTMCrBR0bG1tQA
 rU0PEWgAAAA==
X-Change-ID: 20261214-seca-usb-b51bb4d8d21c
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Wayne Chang <waynec@nvidia.com>,
        Akash Kumar <akash.kumar@oss.qualcomm.com>,
        Wesley Cheng <quic_wcheng@quicinc.com>
Cc: linux-usb@vger.kernel.org, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=938;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=eGW2t5RtDnhK2J/Aot1xEVO+nSZrB1Vit32drwBdpKQ=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrIA6tjOTac8m6wlgzvdTyCiduwfjOtOK/TkhHp
 jswDPPJBJWJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCayAOrQAKCRAFnS7L/zaE
 w6ELD/9Xr0OVY3ahErKVsrqYPCDS0arIC45qWXrCkeENl4crWM6lAqBi+S/S6LgGUpecx/mBjrh
 3pK6mo4yUZnkBEpC+0RGKM4n1CAadVEogMeslEBIzDQGQxAG5q8bHBs8re//nD3e23x3mwAJj2C
 XXrx/NznwoxwQl6l94ejBCauWSgv1VOLEOgj5LwtClNUPnFECvlXXSk4Ky1J8pJj5vaclX1eAxV
 GIwOLcfOU43DcJ7Cvi5pykkYzZ1Coi4LL84E4h+skj4NIc7f3jbmEnEkShRgp/7TjV/cJhI+CAC
 bfPf/rNpPLk2tZEsIqcO2PVR92YBXr2Ub0sukY3LAG42M0dia1dCiL7Z8fd/mXZSZEARfSahlCs
 KA/a05Oo5+biYxBVa8HHOTmbcThSQYhhQoSAVxX/Dmt8YEZv01t9eVOgRvIoibGu8OeayxF3DRD
 Ip7oYDS2csnRtDvq1u/nsNK/zMRs7uF1ikXoBYCiSlHch5dVVrMt+LbEqdvJn3mfENs0xDjHmHm
 W9k4cfYN/axQisqkYXDTt/KdsqM6Sw0acds1myqHZMznxfi9iQJf4xr+45L/N0RxSE5zvrBIrLw
 eCYPcMpSQb05WUjLMJdx0V9pbG7CyPOSCK+mPKKDzfDR3d0D467EJVtjTaFZw1WmJNDeFhMPqgR
 2LSHmy5Rni4BiCA==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-GUID: 5EcSlBe_JYRjqStCe6gXhYYIOk3NEUtO
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2MiBTYWx0ZWRfX+T196wF3kjA1
 kQ+d9qi47Q+Bj9ybuWCY5K3yXXNc/JiyVGlyeM7AJtbjMvH9UBRJE5x7EPhFQ/s9Qww6KtFGt8u
 Pae5IphP21igRLBYFVcWIISmWL3pW0xg7ayiwXpmPHHtevmRRUTTKOHLlQ0wyFA9nGm1yvxKiq1
 spd9BrGxgzKVMYYm+rZmpMacMXjLg7AuDtnJcsySmTYj4etF5oWT1Nm7umFnWuuhFxO4phmxwtK
 g6uqNmgcwuuMDGGeWnW3CGWeg1RwmCO751YxbriRHDA2eTu64lDFj+Ameidl4tdcMrnE2kl/BCB
 sDiY/m+Zq2vX/jCcW/CCb9Ugh77oTSI4Xb13dV/ijZW1xzyX0YkgXmKIeY7Nq4HXYteI+ExDwG2
 snD2w55fxwOr/zvxEVD0ghq0U/jNraf/HT4GlyiJjw3rol+kzkRTFmnQ5vt3zz1O8PK9Ak+il6I
 Ip+SlxFYlfXA5kfGepA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2MiBTYWx0ZWRfXyW7eZVlgFrm3
 4cYcOVvw8pDUEiA/UHTpHRb+dcLwLHZLmOkpnCrVd3gg9s1AdQE9i4gqD8AmZKCug2bfmvWN4My
 qwrbubsDz7hTIA1JziNRTRhcUBpzRlU=
X-Authority-Analysis: v=2.4 cv=e+GT2qp/ c=1 sm=1 tr=0 ts=6b200eb1 cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=EmnG9ksW2TcYSj2vAuMA:9 a=QEXdDO2ut3YA:10 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-ORIG-GUID: 5EcSlBe_JYRjqStCe6gXhYYIOk3NEUtO
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 priorityscore=1501 phishscore=0 malwarescore=0
 bulkscore=0 adultscore=0 lowpriorityscore=0 clxscore=1011 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140062

Qualcomm Seca is an automotive SoC with 12 Oryon CPU cores that's a
slightly less powerful cousin of the Nord SoC.

This documents the DWC3 controller on Qualcomm Seca platforms as well as
the Cypress CYPD6239 dual-port Type-C controller that the Seca reference
platform - Seca Ride SX - uses.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
Bartosz Golaszewski (2):
      dt-bindings: usb: cypress,cypd4226: document the cypd6239
      dt-bindings: usb: qcom,snps-dwc3: document the Seca DWC3 controller

 Documentation/devicetree/bindings/usb/cypress,cypd4226.yaml | 12 +++++++-----
 Documentation/devicetree/bindings/usb/qcom,snps-dwc3.yaml   |  3 +++
 2 files changed, 10 insertions(+), 5 deletions(-)
---
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20261214-seca-usb-b51bb4d8d21c

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

