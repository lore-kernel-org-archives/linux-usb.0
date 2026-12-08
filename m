Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796701611;
	b=vcfniNKnWiygPNQsS0U3ks6njSXFWkNIL6q6iZwJuCfOMFQyGmuJ8wWAqiS2gBHyxjz/
	 n5nN9D3+zPhEktobdWg/gBRS63jqLJy3fX+//tYI8OZ85076Lyxk+O05N9zo7IxmHqsxp
	 wCBytxBfTwijfT1l1rfn9GCldN+aIkVI0lNI3Bp0CASQs7Gz1bGazAIWLZzrgAujpBUxK
	 V81A/My1y7wqERClKRshan2IEwctYsoSPY+r7mjaG0VZJzakNTlc8Aa+NY2wnYbptPc+R
	 ghH1Xbi7PJZZdZXJUQAFXaTi7p7Vu8mpUcmX7Yxh0lOHtE7PY/izoNXniHDwqVAvWrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796701611;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=UiGOsUmkxj5xuRK3AsV/ucEzDn7WD/r1Kn7VSVBPzVo=;
	b=qELwpgmoIykzDTvZPMnZEeqwTDuULMSajoThz8+A+ieg2MjhIymu7vFunP0WF1K3dVxj
	 nDOM2WkaHvWQR8CSafDNhh/YcIEmPB12iiIL26Drt83iNzsp52FvpbRqYxFEfEtWYgQmi
	 Zpxg4u0YXX2d8sXdBQoEvf5y0ycDlvvJ5UzlhtsyZaGo46A/N76Oewt8Hwb8oL/sEczcx
	 V4rRDDK5oSCGT/psu/4isc9A2bZTExetaLRxnHQI9LxJ8foBYpkJ/BROcMt6kk0G8w0cR
	 Ex5sveo0MoLtFZDFaHVxTiIvV6zb+r8hYTHSyUB+OSMlS4dfaZp+jtUpiKJUnVa/zlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZqTk6VeU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TmPzsdYO;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4320C606A330
	for <linux-usb@vger.kernel.org>; Tue,  8 Dec 2026 03:46:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4320C606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZqTk6VeU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TmPzsdYO
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7NDMMK4098417
	for <linux-usb@vger.kernel.org>; Tue, 8 Dec 2026 03:46:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	UiGOsUmkxj5xuRK3AsV/ucEzDn7WD/r1Kn7VSVBPzVo=; b=ZqTk6VeU3+hIia0I
	ro4hxrhBQUGQiFZU2GGTFY04D+S2O/Y2PwcJ3nl0CXIRjwfCEeu3dh2cbZvUmBVD
	XiGol0jjQnxO9qL9gLRlLip1b/j9ZPvMYfMLa5TgNg7LVS1oNN/yjsSmgME35FP/
	dDxfkYFQyzWJRtKDE8/1XYrIfd+SWNnMCMSeon2WDPJ0QCkMBjqtk6K3Vp4KAVqN
	IXrs17rZteoTEeosvpR5sJ6hO4NoK2unlumsohRIIUW791mS3PcU9HaseCP/cXT+
	bZ0VwUo4c6VDQioYs7gqpPabTm2D5H6zrpQ5VKXzphjs6M9taEn47qF/7rMqDVFf
	EdXYbQ==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je58fh13d-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Tue, 08 Dec 2026 03:46:50 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f0578f1d51so57643765ad.3
        for <linux-usb@vger.kernel.org>; Mon, 07 Dec 2026 19:46:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796701610; x=1797306410; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UiGOsUmkxj5xuRK3AsV/ucEzDn7WD/r1Kn7VSVBPzVo=;
        b=TmPzsdYOHWkGfP3WaKe5hQRE0dm04uVZY5a3g/eEZCIo1JMbKwDgOPMHT5bLMsEImR
         1dJ2KXwloO0gD9Wwvk/x/rqzslbxyEwsQiMnhwGjwDauMLn2sgih9aBS6nbcrFpqOcxI
         iHc+hN9yIaRLreXL+mi40RBI/GLoWSpa6Q9rWaaWXMYuAUHwGjjVGcl3qs04iC4o4wVW
         jTeDc7uTcaRB4OaaMJSSlTFrlstVN6D/rTTVXN68Q/US7UTImyJM5/UuqsrQm5Eo8uO3
         8NTD4fmvfM3jyp8w8Ji3oFeWLVLSYZQElUOxe3Cp3srXxZrhZ7b7vsO2q86XqNWCiIO7
         XheQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796701610; x=1797306410;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UiGOsUmkxj5xuRK3AsV/ucEzDn7WD/r1Kn7VSVBPzVo=;
        b=Ebk8w+wrFi8MCIGNfTYJWf1LoHj8obYYMTiGg1zQtR/gFnY04aBqskLIFJG8U65UEX
         jKg055HQuyWDyJhpTpNjXkh5znO1+f5N5Q3AXsJSZWaek9Cu0Lu3h11mW2NcbzyTB/Bd
         l97WN/c6ncHzJUriaiVsfXJRiEHj1p7yevW2CcbSzw6osjTGj0LEEv0e0Ul4TVQKFs/g
         alQUT4BdNebQDaE5ebXhFA+/H5hVpTsGZaYrL7nUR322eC46/TeBfaIJ3s89dNbVTw+P
         75tJrQwEgXC3rmr6LgTv5Wp6fTwQ+kTorC19wcNbMZMrb6ROjJKvrq9rZu34E8uwuK9f
         6SOg==
X-Forwarded-Encrypted: i=1; AL+hErGsz5pZixKRm7MpEro2sLXXFaYkXpZSG8uDWttGwN9gRpxkXANQEH4jPiVIWNb0mpUHRksAx0kGviQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEshI6d3ANsQwLhxX1vhu2n+TzECa0FR/e4QBHgjzKz5YdhimVl
	+tvfGSGFjPBH+dg0POcWUWY19Y3qDJZDuJMPpMe00vwHlSJiZhAuqmx7NtJvJtZLiKaiu7ncTaW
	ZeDP/W/Ei+b27gBs6ui2t9QKoXMon7RiqnND+4yVzGPrrkW7ZU6KUrM2Q4tb4loE=
X-Gm-Gg: AZFdTZeoXg/Eew3cAQtd+lCHt1p3pMhxLoG9AosA6+JXAjyUCeEqvCXJc4ikBY6NkKI
	tK79AssPc/9B09nfYwhwz1nMZbDGwRL/Nwd+aEdnRwsNxZmfEASVhxG8Y9vC+18cADz/2RK+ikc
	hkYRRSsR6vFIURlnaZayJPDympjaFptDBMiS4ha37JCF7W+f38SPFOmnBOCSmTyi+US0bHtHFh3
	47uvdU5drEO6+MUdEnd7i18O7j+9kqamDVjW05dgL+IwYapjv4wOx1F9xaG11Pbum3rInKN8gwe
	g6l001EgDy159v0wDIdMvFGQ7PUjfvAipFnuUMP+DqCg1OXE1eNxLf1agCQH4hbQN6LuSE33Hm5
	fzfs3MQCLW1yANsEQRfoQWB4K+AjaiLAqaqWGdC1lm7T+2wSKPQCcdnlea7h0t0yLbRA/RtrMj8
	Y42HwX
X-Received: by 2002:a17:902:e847:b0:2ed:352d:c619 with SMTP id d9443c01a7336-2f1ba1f1085mr155253955ad.46.1796701609630;
        Mon, 07 Dec 2026 19:46:49 -0800 (PST)
X-Received: by 2002:a17:902:e847:b0:2ed:352d:c619 with SMTP id d9443c01a7336-2f1ba1f1085mr155253785ad.46.1796701609220;
        Mon, 07 Dec 2026 19:46:49 -0800 (PST)
Received: from hu-jkona-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b793f321sm58800275ad.46.2026.12.07.19.46.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 19:46:48 -0800 (PST)
From: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 09:15:56 +0530
Subject: [PATCH v2 5/9] clk: qcom: negcc-nord: Register set_hwmode_dev
 callback for USB GDSCs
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
Message-Id: <20261208-usb-pcie-gdsc-suspend-v2-5-9d9ef2e48434@oss.qualcomm.com>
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
        Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Proofpoint-GUID: _iDNvy6ninjsoGUL0XysV9r9vPuA_M95
X-Authority-Analysis: v=2.4 cv=bKyDs/+Z c=1 sm=1 tr=0 ts=6b177daa cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=32r6SAiQXB6oHuvut_cA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAxNCBTYWx0ZWRfXwPMsTvCgAVPY
 lIVNNC5IbMzwfXbDUOQ3LK3LCLtE1O4lfr1FIMTKPzXde0Fxzv4jsnXK9P7LXe0UZ8Zp82bQSFx
 xAMoWqi1XO5YtOEWbnfPZ2REHHRFn/o=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAxNCBTYWx0ZWRfX1tXpU9eSlkxa
 CkrailOaHMJ3IJrccZUWGIHKRwcEATcl8RVqGvXINrErJZO9FBz/zcLN9rqK9Y2fILy5FB1Mpyx
 GQvWDgbgunbQEYKOAZauA3wFOwKlfvZLW7eRUUbl9oTgoJLhgG6yMG+bHfpQV76oR//5GZlC62v
 gQUH1/FjfzKNTqbYtUgs9SxIzKgRacs15IgRLG7GDoZ8Ugcf8+8pj7WSx/wYT/uHwreQb03PwwW
 RJLsVQV/lizk1iMgyTg23u96Nqd8RGMEomjKupWkEye3mWnZY6yrE/BulPmEdQVh0zDu1eIu0Ut
 66ugKkdcSyGJzggS023n7H27+ly2Fas4M/ewFIsZjEZ8tPGb4Dnb8Up6pBQhafrd5WdkWhzlVxn
 J9NzFTWoEeZSo9x7wmAik8AjBAblWmibKjI0Wp8XIEIgzlKWu7Bz7Wh1jas/JI8NGsDtNUJgv+r
 9Lv70DxDe8czcTXnAdA==
X-Proofpoint-ORIG-GUID: _iDNvy6ninjsoGUL0XysV9r9vPuA_M95
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 phishscore=0 priorityscore=1501 adultscore=0
 malwarescore=0 clxscore=1015 suspectscore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080014

From: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>

Register gdsc_set_hw_stay_on as set_hwmode_dev callback for USB GDSCs to
allow the USB consumer drivers to keep the GDSC ON based on the
requirement in USB host mode.

Signed-off-by: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
---
 drivers/clk/qcom/negcc-nord.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/clk/qcom/negcc-nord.c b/drivers/clk/qcom/negcc-nord.c
index 0e33737475d98f1c37853a5e234831d03dd50aec..78b5f551d61d7f8a5d363adb1f364135ffe1b3bf 100644
--- a/drivers/clk/qcom/negcc-nord.c
+++ b/drivers/clk/qcom/negcc-nord.c
@@ -1711,6 +1711,7 @@ static struct gdsc ne_gcc_usb20_prim_gdsc = {
 	.clk_dis_wait_val = 0xf,
 	.pd = {
 		.name = "ne_gcc_usb20_prim_gdsc",
+		.set_hwmode_dev = gdsc_set_hw_stay_on,
 	},
 	.pwrsts = PWRSTS_OFF_ON,
 	.flags = POLL_CFG_GDSCR | RETAIN_FF_ENABLE,
@@ -1723,6 +1724,7 @@ static struct gdsc ne_gcc_usb31_prim_gdsc = {
 	.clk_dis_wait_val = 0xf,
 	.pd = {
 		.name = "ne_gcc_usb31_prim_gdsc",
+		.set_hwmode_dev = gdsc_set_hw_stay_on,
 	},
 	.pwrsts = PWRSTS_OFF_ON,
 	.flags = POLL_CFG_GDSCR | RETAIN_FF_ENABLE,
@@ -1735,6 +1737,7 @@ static struct gdsc ne_gcc_usb31_sec_gdsc = {
 	.clk_dis_wait_val = 0xf,
 	.pd = {
 		.name = "ne_gcc_usb31_sec_gdsc",
+		.set_hwmode_dev = gdsc_set_hw_stay_on,
 	},
 	.pwrsts = PWRSTS_OFF_ON,
 	.flags = POLL_CFG_GDSCR | RETAIN_FF_ENABLE,
@@ -1747,6 +1750,7 @@ static struct gdsc ne_gcc_usb3_phy_gdsc = {
 	.clk_dis_wait_val = 0x2,
 	.pd = {
 		.name = "ne_gcc_usb3_phy_gdsc",
+		.set_hwmode_dev = gdsc_set_hw_stay_on,
 	},
 	.pwrsts = PWRSTS_OFF_ON,
 	.flags = POLL_CFG_GDSCR | RETAIN_FF_ENABLE,
@@ -1759,6 +1763,7 @@ static struct gdsc ne_gcc_usb3_sec_phy_gdsc = {
 	.clk_dis_wait_val = 0x2,
 	.pd = {
 		.name = "ne_gcc_usb3_sec_phy_gdsc",
+		.set_hwmode_dev = gdsc_set_hw_stay_on,
 	},
 	.pwrsts = PWRSTS_OFF_ON,
 	.flags = POLL_CFG_GDSCR | RETAIN_FF_ENABLE,

-- 
2.56.1

