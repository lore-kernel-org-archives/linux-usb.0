Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796701581;
	b=b2+BwkFhBrsyc4uz2XXNNTV9E2ruVEZMwPNIUpFHlPYSNVaBvLIKVu+ctmpISPQG9GNp
	 E7mEo5vsihKaKEaZBPNbf0dDqp3X6dR5kwHrsJ+DS3FnSDXo/il/2pQ+jWLJetIlCJVJJ
	 Emp2uIkDF7ZqkXGs2VGBe9AoMg3ubir1Ci7Cw2rAVs2Sbg7XCJ/V7m+WP3t+5FZRwzVVm
	 1aR0+z1YOvmomhe9AqQNnZDWudypA8XBzxVNYiiLTBwgSZqGsFSwkPTKUE74plOTnGrkA
	 USHPl6iNjArK1OHfS64sZvYUblBCyk4stN/K8EJ9o6ym61cDOuqdEk+31E52ASOlNFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796701581;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=+tAQ4E4sSN/itxKw6l5Nz2BvQzBQTz+d7KDjsH5duUk=;
	b=j3qRB7qx2fC9vGeEKI511txjTbUmgy2tIUgDVsv0BSppi4hQi/G2KURhB8KujqrytRdz
	 YDfx+z/SOP8vtvRcjrOBruTFgMEJQ1hfQv41iW/rBcnPRHcV8zXxCT1AfA2tD25vxYDTz
	 NrxM8O4wgaVE7Hp46Qe9DeLY6YYcxHaH5ymd+kdp9aJABRQs9q7StZw9F4BkP8IVjdjEz
	 ftG2jK41M51/3kY6cqoxzOnBqXDCgHjuapg9OBeQkC9I2lN0jnkvW+UB+cqcJk/PsuX51
	 kc75CbwlUySF8ziw+IwhM31eVXhDal7G9Wha2BLDEa/nBcuWMTCS32EXJs1oo58eDXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gqWxUjqP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=by0b3mFs;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A7BC606A330
	for <linux-usb@vger.kernel.org>; Tue,  8 Dec 2026 03:46:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A7BC606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gqWxUjqP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=by0b3mFs
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7NDMf03117789
	for <linux-usb@vger.kernel.org>; Tue, 8 Dec 2026 03:46:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	+tAQ4E4sSN/itxKw6l5Nz2BvQzBQTz+d7KDjsH5duUk=; b=gqWxUjqPLIuL5ZoP
	Pfvu55rKRVndnwITmeTL6LkOXaIBLXEw8/I+JjgmuN9uo/Qa3sGLuR7PA5Z2mvc8
	rKpUBOEXR71rDH7dXD9ZSuTwamPY+SUWyXKReTrLdqjxfDIPZuSBYQ1elrgthRRo
	ctBKZZ+NWl14n93WPrD6lgkinhq+X+4sJ+7I1ah2u2YkMQUFXt9mci+fuW7IYPFT
	AxrFRRF7afFxnJmGgVfOghTI51mJ+ZPqbpzdJFEUaKxcq23t/pEo93byTGZM0QRc
	bFEoW8jTI46Ou9IetaBguv+rJN5ZC/dXotGcSSxYWD7w6U3uEbaqGhbzN98J00BP
	2zX+nw==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdw9vub17-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Tue, 08 Dec 2026 03:46:19 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f040056fd0so3279825ad.1
        for <linux-usb@vger.kernel.org>; Mon, 07 Dec 2026 19:46:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796701579; x=1797306379; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+tAQ4E4sSN/itxKw6l5Nz2BvQzBQTz+d7KDjsH5duUk=;
        b=by0b3mFsYwiXfyCkg7ygkaqG7Fl4zGgsN9SrHcnaeHV+XBjLHVj62kzohtggb/Rzns
         zbo3f6htrqMPSDyURw00/W5+JeVQbAp8v7PXk+kO2IF4Dwo2usgStJ0DyKmGSMetr3Ki
         GF78DynEa2PVxBgmkgakEZb1zCw9vISNYqqpb+21Ex2Nf6lBwJjosL+WiMXJKEBKpkfs
         MY3CyDcu5NeMIOA7wO0wHt9zo0OE1gEc+itwyJ81ACZ1aDx2wl/SMpa1tCakA0BljzgS
         YmHnxNqJhdJ03pvhuAUYKfl1Ruh5OGgJvah+k9TPZRX5t+DrBBZ01sRACUzd0alKEM2g
         Yi4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796701579; x=1797306379;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+tAQ4E4sSN/itxKw6l5Nz2BvQzBQTz+d7KDjsH5duUk=;
        b=WjL7OAEV8v2FPbKjAXNFLDlgFRbmNHc2xGIuvU1Q0hIUWmbsIcjporgGg5hMveVFhd
         RSvCmhNaPyCV2akW48naL58lbzxOHNNPHXXt/hpj31S2T9Qisih/PGISK8qHon7WYIf4
         fxvFJWUPOPW3S8wHhIJhFiJDebg1vJAg7MaacjLXk7nT9PkJtVtVk+v1UuDSrwoKNKCO
         eufcDdw4J5f1w2J5hFDwuHIGCrNNacFYJYIRpiN3AJGNxzL5aK4ni0/foL1DRNT/F2kQ
         Z3jgRdcz+wL9M3Sp5WeyxIawwF9Gc0KggjaxOCrqjJ/nx7QQ1vj6kMsqFt7ISK66qU+x
         jBew==
X-Forwarded-Encrypted: i=1; AL+hErFSLU5F5pcmQHqpktDARPSqMnynBn+jGkpN/xZgxfkmD7MF8I+r2pZumvwLzSdxgXG7Y9mLioToI6M=@vger.kernel.org
X-Gm-Message-State: AB4q+uENBwT0DBsCtGTsxLLmtTq5RQRtJ3o9lbuNGiI5HIt571E593Xy
	9b54rkWDbLwh/6tsAGoomXqvdUICKQC/LYzbmiPxi8G+9YQNLUuIyvz2cRA9OESf/3K4Mncv23G
	E4sfGh/4IorMnSv9YDpceb8M1DSF7rUBMcJPKWSrwFqivJN2hLwM5M2Y+3xcyi3w=
X-Gm-Gg: AZFdTZcuDyvfWh1PclgozATVIAHeoLfJDy2of5MbJ6QjFwTtOT4IKPUkWPTS/aG4aOH
	INq5OQ2lrkfpgsf086OEQf602SCE1S61Ve+hhNtd/1tlvimxcb9Vi+FYff+RSa8CSPstYCfdLi/
	zVKGyPyZe/1DTVKaexjnwWEwCBCt4M1JRUuqtY4ol27UpMeCynTZLFqn+gM9qmqP5cxQcF7urVR
	Ui3v6WtKjxySypD0LZlTFIyBi6KeLD01wi1ByRJpvzbLvJhwCbxc3VeqH2OexQKG7Oj8oL87q0S
	HiNhnCULJio3Ph9KBVUuKPluJxg0Q6PedmlELyVtnQOoBAX4dhry9QDHEsHK3X8aS+ARYCyHFUH
	p8dyjbvGfMNcrjcmIPYsVfhHVUSXHdNKTEO4SgVGotzPnqpMcGbdb/1r08v0fbEKCsEyGIIBtVc
	NoLK83
X-Received: by 2002:a17:903:350c:b0:2ed:238b:7db1 with SMTP id d9443c01a7336-2f3fe160bf3mr10577535ad.13.1796701578876;
        Mon, 07 Dec 2026 19:46:18 -0800 (PST)
X-Received: by 2002:a17:903:350c:b0:2ed:238b:7db1 with SMTP id d9443c01a7336-2f3fe160bf3mr10577285ad.13.1796701578391;
        Mon, 07 Dec 2026 19:46:18 -0800 (PST)
Received: from hu-jkona-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b793f321sm58800275ad.46.2026.12.07.19.46.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 19:46:18 -0800 (PST)
From: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 09:15:52 +0530
Subject: [PATCH v2 1/9] clk: qcom: gdsc: Use GenPD hwmode to keep GDSC
 enabled across suspend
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
Message-Id: <20261208-usb-pcie-gdsc-suspend-v2-1-9d9ef2e48434@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=bd7+w+PB c=1 sm=1 tr=0 ts=6b177d8b cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=NuUCN_VPl_z90dSYpTgA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAxNCBTYWx0ZWRfX9Pgq/QNU9k3/
 OYI5W4pl2qKSlIbRFZzUQo4La3jf0RbeendbbH8ue0voSjvzqFA2tVwsLB9dQ0+kqE03BEeHEhV
 1o9AQuIryOtUFG9H0QgRkJgjL1M2zgc86uz2FzVGNP3JPRS4Q8GmpWxl/gJawEfcCmu84gqN2kp
 O7w4fLoS7/czK57ZGjUAHjnCyS9qnUfohcyHVRd7kqQpimfqVW7FwfiRcyYRoI8ddgNPxUovNn2
 mlkwWnNUFjJoUVm7pSWoC/p/DBQ1e0Ug954wd6baEPPf5Wm5+avEpzg4f1lqS+TgS4FXLQfXQD4
 YXbJZIBwCOhm40d4K6cf4Ox6iym3IRn3dyv3kjIatgsW9CrfJJtiidv1UIEs5M3xK7RHo9Byvl2
 ODAHoJ21KoR9kDU81sdrIyc1ikH4NYAnzDeM70cqkEL/q5Xyuo81xCM3JCR0zMwDbuxFhMB9Y2B
 MVScdQz+ea/PAQLULpg==
X-Proofpoint-GUID: RHTT1tPrbAqEJ0sWEbmaPiKmtiH2Mevp
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAxNCBTYWx0ZWRfXx7zf3JOFZ4hC
 CCc37rH1mzsmTII7yYPoJY3W9ZoNIn84E2A8q2C2vQ5Llxzqgbe6uiLYzoeckjN4dze57mlQFh9
 2wMdaMjgAIH+oSs1s6ZIsvUhAmufzQc=
X-Proofpoint-ORIG-GUID: RHTT1tPrbAqEJ0sWEbmaPiKmtiH2Mevp
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 phishscore=0 lowpriorityscore=0
 impostorscore=0 bulkscore=0 spamscore=0 clxscore=1015 malwarescore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080014

USB and PCIe GDSCs need to remain enabled across system suspend for
certain use cases, such as USB host mode and PCIe non-D3cold. These
GDSCs currently use PWRSTS_RET_ON, which keeps them enabled after
their first enable even when consumers no longer require them.

These GDSCs have a HW mechanism to stay enabled during suspend while
allowing the parent voltage rails to turn off, with HW handling the
parent transition to active voltage rails. Use the existing GenPD
hwmode interface to let consumers dynamically request this behavior
only when required, and clear it once no longer needed, allowing the
GDSC to be powered off when unused.

Reviewed-by: Taniya Das <taniya.das@oss.qualcomm.com>
Reviewed-by: Ulf Hansson <ulfh@kernel.org>
Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
---
 drivers/clk/qcom/gdsc.c | 21 +++++++++++++++++++++
 drivers/clk/qcom/gdsc.h |  2 ++
 2 files changed, 23 insertions(+)

diff --git a/drivers/clk/qcom/gdsc.c b/drivers/clk/qcom/gdsc.c
index be9c14eb7b064f988bb4b330c8784cab82e43b2d..7b2b9ad0485e6035af6c72d035ceb2bb8f4155e5 100644
--- a/drivers/clk/qcom/gdsc.c
+++ b/drivers/clk/qcom/gdsc.c
@@ -345,6 +345,13 @@ static int gdsc_disable(struct generic_pm_domain *domain)
 	struct gdsc *sc = domain_to_gdsc(domain);
 	int ret;
 
+	/*
+	 * Skip GDSC disable if consumer drivers requested
+	 * to keep the GDSC ON in HW even after suspend.
+	 */
+	if (sc->hw_stay_on)
+		return 0;
+
 	if (sc->pwrsts == PWRSTS_ON)
 		return gdsc_assert_reset(sc);
 
@@ -746,3 +753,17 @@ int gdsc_gx_disable(struct generic_pm_domain *domain)
 	return 0;
 }
 EXPORT_SYMBOL_GPL(gdsc_gx_disable);
+
+/*
+ * set_hwmode_dev callback for GDSCs that let a consumer request that the
+ * GDSC stay powered in HW across suspend, instead of being torn down.
+ */
+int gdsc_set_hw_stay_on(struct generic_pm_domain *domain, struct device *dev, bool enable)
+{
+	struct gdsc *sc = domain_to_gdsc(domain);
+
+	sc->hw_stay_on = enable;
+
+	return 0;
+}
+EXPORT_SYMBOL_GPL(gdsc_set_hw_stay_on);
diff --git a/drivers/clk/qcom/gdsc.h b/drivers/clk/qcom/gdsc.h
index 2f9665b664e606234fcc632c3f6b302a448d06a7..12bf74a1b2a431cefdab955de15ae6b01db7a10a 100644
--- a/drivers/clk/qcom/gdsc.h
+++ b/drivers/clk/qcom/gdsc.h
@@ -79,6 +79,7 @@ struct gdsc {
 	bool				needs_icc;
 	unsigned int			icc_path_index;
 	struct icc_path			*icc_path;
+	bool				hw_stay_on;
 };
 
 struct gdsc_desc {
@@ -94,6 +95,7 @@ int gdsc_register(struct gdsc_desc *desc, struct reset_controller_dev *,
 void gdsc_unregister(struct gdsc_desc *desc);
 int gdsc_gx_do_nothing_enable(struct generic_pm_domain *domain);
 int gdsc_gx_disable(struct generic_pm_domain *domain);
+int gdsc_set_hw_stay_on(struct generic_pm_domain *domain, struct device *dev, bool enable);
 #else
 static inline int gdsc_register(struct gdsc_desc *desc,
 				struct reset_controller_dev *rcdev,

-- 
2.56.1

