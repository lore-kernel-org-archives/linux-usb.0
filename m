Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796701573;
	b=vjMFCfORELOrvLqYD3aOovwaKZ5trxTm9B2F7uOUMj+vuluCKbGdLBQwr14UXrvP5hIz
	 xbV0WroEIFBr1RfWN6sMa2ZvkhUQGHNRZnLu9rAordV2tFz8XrjwOnM5bowwBUvtM8Qiq
	 Zag/VbetCmDlNU9NV0yr+EpvTH/oqb9gQCepnlCUYs8UfwcHwCu5jXKH/ENvqibcb6tWu
	 JV5UPK8k5JSi2ZXiaJIExFdTCmp73WE1JoGsvDKB+WLsBN5pZGfLOl9zExF6OP2dwm0E2
	 +jxgbX3z9/D8nrYI06peKgLuTmAdhbqFB7/1q5T+Af2ffqFO/KhRN1Oi8m33M2K6syQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796701573;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=5uj86q7F7LkX6mzwDRRRglcmI3knE4IgAb41eRt0U5c=;
	b=FXEHHu9doDuBjNCJU2PR12f51fplQsqxsp0+QnuTM/ar8yYuPBG7ZVoZoJIz8uPrKcWU
	 tvcyfMH4IfCMXL0Bf4ngQLieQBe5hgx/kN+M+jDWPczJTiquicqfsw5laWp9xoS/MVgcF
	 Owl4WGqFbknsPDjeAXKsxsTerZmVezQ7Mu99gmUSYprKFihhMRPp8BrPlSUDxbdrVIQzx
	 rnHRs80LRmWYD693X5WdTPOJxxiijpIB6d9rS/UKsOds3Tk1tEAOZiOemgGkQi8l143F2
	 5qYhRASakNLKgs0Jgq5YHUaDh+94CfC2ALHOARwp7t9VODDpBXHGPo5dNsIDGEeFhdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MbSMQTg7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="jjBd/qcb";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C240C606A333
	for <linux-usb@vger.kernel.org>; Tue,  8 Dec 2026 03:46:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C240C606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MbSMQTg7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jjBd/qcb
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7NDkRk345810
	for <linux-usb@vger.kernel.org>; Tue, 8 Dec 2026 03:46:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=5uj86q7F7LkX6mzwDRRRgl
	cmI3knE4IgAb41eRt0U5c=; b=MbSMQTg7JM0WAt8B6S7azij0gEe9oRhPHVysMp
	QWnVDb7sgpY+2TLrsBvdxux84YzwghiDwB0U3ESEM/9+FhLP6hGUmRio2ll08ChT
	FVPMoYZz60wa/t1JZY1GDuaC+3gRUm46nW5iwB/gT2gb5reeG8yl8J4s1kLw1J+q
	ZwYw4vf4I1HVHxOa8XCQoofBIeZtNpfkoj23dNHJvn7i3JkiAmmaf/mrMIr5fYVj
	CJuulBKPqTGJY+VfQ7s9BnM137hiGOqVC6DbnHqUEgfh4BYnCTOQLo2t5+GLiBbG
	0am2vGZ1yL7SvNaPE1ODEbo3V7CbZWNJ8hfaf8cNEbQ9yGeg==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jduf43s1s-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Tue, 08 Dec 2026 03:46:11 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2edd25534afso3678105ad.2
        for <linux-usb@vger.kernel.org>; Mon, 07 Dec 2026 19:46:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796701571; x=1797306371; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=5uj86q7F7LkX6mzwDRRRglcmI3knE4IgAb41eRt0U5c=;
        b=jjBd/qcbmuB9UmtPEH94EbgniruJ6BHjkU256yPiVy2s8/EdD+viSvn7SfTqrGJv+R
         Q58lYIvhFB+RfQer6tXbpO67PKAeEL2RDvpUBPJZh12YYWN3bYu8HnGXiaH/XtJzC5N0
         6lJk8RjFaxgrzu6daxVk9vGjGqBgPfr5kb+PguwmNlTX58w7fB3+tSYcekDCx07EVNkr
         CI7SH+lKMHQI13EHH0i3yE8Wf98KVzKNFFC6YdUL0kDNWZmaYbjReMyON4u2Etl1a0Fa
         0t21tyjVaGgaU5WFdks3soG4C/TDzdFGeDGNQdef9qL4YQAtPNtJe7tgcBfAeDyN8nsI
         Bnxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796701571; x=1797306371;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5uj86q7F7LkX6mzwDRRRglcmI3knE4IgAb41eRt0U5c=;
        b=QwmMFWY//G+aBXX6hp6cEt42agmuBmTsofSERYtXflmltDduw85cJ3D+x7UvCgfC5R
         adsbzJassHD7hlExRkDN0lgVdDeiAY7BctXF6sJfpeAZ41a1snzn6ob3hh+qR05jG1de
         YWo7P6hUdffGiiqaKqqwcjtdKrF+9zcPVkT4UZ1uaX8LzwnRcm3e1ueuvyYGiugyEpLK
         LdtyQRKi0U/USdi1nOJQO3eCsP0MYRKrqMQ4qUvG2XLX1dhu4hXO7GjmwNNirWBzcdkS
         e+UmAdgfDZ+6xfr+eJnPkhoRfOTdsKK72zummrounn06shd5DfEzu6uT/Dqr1btpVtVT
         2UXg==
X-Forwarded-Encrypted: i=1; AL+hErFmUK+el9qlQBALnENGCS1+DOC8rLn8noNdlfDBjAlzTaxtCyhL3yVWmLOH6pv2WHaffGIAV7z0vEQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uE6O5A8EYu6/63SWbpZuI+WEm4W0rUqvnaJxSkkMnTYx7Pl25HJ
	gJlrxc1dkt1lHMr58fvZ4hNzTAywvpaGZmzFsVcngUErGTi5jG0Ckz9OmsC+gYTPsvOpLLrURP/
	4KVa5MlQSU72v0ZYH8LjAX45yE7SPwwfudsh3u695V5OzyrThx0+GM0yv9HhMlgU=
X-Gm-Gg: AZFdTZd+YVuOdwiDXKJ46VCx7g6I28eGLJMcqemhb11fdP4DqnJ/JQsd2e5dXMQUsLI
	9RF9sRuUl1MV/WgJ9tSdzV73vUQcoZwImYSZlKoiNDWVaRa5TKQ1ing04ajsZ9zSsi9fkxkTP+l
	H+BBsdMUMiZApWYj9ncQIE4i6n77AQ+1knwBa4gcfsXfHiWk4fx8MbMoqjgYGGxA4WK+y9nGfu7
	AsuYsASjLFN9Lhb87kO7YBNR3lWZRMVtIowBFilbWkeOQ0NBBS+Sf7CqBrSvDo76iRF2ezUQLKO
	g5mrx0I6liYSaBVPvokL8PstR9cDIZoBStcAzkEtm36f+aoOlu9JI5pzFO6zfrXTFMAYKnNDlio
	HYetqDfGW8ut3dZ4G7nol4lnZPNDvoQWW3bl/pvHhJ3R7NZ2SpOcz5uijgwaBzOiOkwtc4gjo7T
	4qlEle
X-Received: by 2002:a17:902:dacb:b0:2ed:b7bc:d2a4 with SMTP id d9443c01a7336-2f1ba24f971mr131373635ad.62.1796701571188;
        Mon, 07 Dec 2026 19:46:11 -0800 (PST)
X-Received: by 2002:a17:902:dacb:b0:2ed:b7bc:d2a4 with SMTP id d9443c01a7336-2f1ba24f971mr131373335ad.62.1796701570728;
        Mon, 07 Dec 2026 19:46:10 -0800 (PST)
Received: from hu-jkona-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b793f321sm58800275ad.46.2026.12.07.19.46.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 19:46:10 -0800 (PST)
From: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
Subject: [PATCH v2 0/9] clk: qcom: gdsc: Allow USB and PCIe GDSCs to stay
 enabled across suspend
Date: Tue, 08 Dec 2026 09:15:51 +0530
Message-Id: <20261208-usb-pcie-gdsc-suspend-v2-0-9d9ef2e48434@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAHB9F2sC/3WPyw6CMBBFf4V07ZBOxYKu/A/jopRBGuVhpxCN4
 d8t6M64meROMufMfQkm74jFIXkJT5Nj13cxqE0ibGO6C4GrYhZKKo2oNIxcwmAdwaViCzzyQF0
 FudnvrS61yqQW8XbwVLvHyj2dP9nTfYz48FmKlpjNio+2BR4HSlngLt1ilknMAWHwhuMXoUmvx
 545vY/mZvu2TeNYNKVhgmXhwiHp6BHgi8rFYm0ch94/13ITrtpvj/xPjwlBQlbsjCzqurK6/tW
 e53l+AwtWxe03AQAA
X-Change-ID: 20261126-usb-pcie-gdsc-suspend-7a99c6b62406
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
        Ulf Hansson <ulfh@kernel.org>,
        Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>,
        Prashanth K <prashanth.k@oss.qualcomm.com>,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Proofpoint-ORIG-GUID: Uk1Tcb3Xoqa_9Cg4gCnPIpsml1XyC3uC
X-Proofpoint-GUID: Uk1Tcb3Xoqa_9Cg4gCnPIpsml1XyC3uC
X-Authority-Analysis: v=2.4 cv=dJszC+Zb c=1 sm=1 tr=0 ts=6b177d83 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=0qTSn6B3-eQCO6aYgLkA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAxNCBTYWx0ZWRfX6fB0s7xokdo9
 q8AuxUSPeWnpI297r/z7VHfESqJam82mGRAulOhduzwz9yf+K7mirfyOJom06idg+nwEbG8oCJJ
 btAzOEBhjKtCmMR20CE5NxmWUXXQe7U=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAxNCBTYWx0ZWRfXyPXREoCEDBSf
 UJPu0UQrhZE8tSSeM3Ba+G+gzwubIfEEiVwfoRD4VCFgGL7iplXzPjqpYwRHx5DSS/9lSTjB/rA
 AzpZcILzeUXWtcAuUijPa9Pk3TtCjn2eKIr7adFaNjvNci1ObH4XjUjByJ7mtb0uubLzlVXqY1A
 JvTMNDe6YbHgr6ekXF7/+1rtw3oltdzjFdJZoaFKJVanx1XfFT/t1dqJiOLBFE/dLfTYUSFseLt
 ZqYBsbBK9+y6CtmnYyr9FTd9h/tCzev5LjgHpAYFLBEMt31Ku8MmxTpf6ERr5SwKBVL9Dn0DNmf
 BaXQoDVS8dRcypYnSDKX42JFYsaVZ16nmJtAmMijQCtyR0h6NGMm+xgoh1uBBrHE+V+4u4nRXOn
 ucC+Ul3XPnuc2YvjFOtjIMd0tquOGsqyXR9rKP9079ZSnE6A0kmQkw9fWXwQcSG3Ufe5vtnG8hB
 t5UgOrQ35wHAN+BFrEw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 adultscore=0 suspectscore=0 spamscore=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 priorityscore=1501
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080014

USB and PCIe GDSCs on some Qualcomm platforms need to remain enabled
across system suspend for certain use cases, such as USB host mode and
PCIe non-D3cold. These GDSCs currently use PWRSTS_RET_ON, which keeps
them enabled after their first enable even when consumers no longer
require them.

These GDSCs have a HW mechanism to stay enabled during suspend while
allowing the parent voltage rails to turn off, with HW handling the
parent transition to active voltage rails. Use the existing GenPD
hwmode interface to let consumers request this behavior only when
required, and clear it once no longer needed, allowing the GDSC to be
powered off when unused.

This series adds the set_hwmode_dev callback for USB and PCIe GDSCs on
Qualcomm Glymur, QCS615, Shikra platforms and for USB GDSCs on Nord. This
also updates the corresponding USB and PCIe consumer drivers to use
dev_pm_genpd_set_hwmode() to control the GDSC dynamically.

The clock and USB driver patches need to be picked together on Glymur
to avoid functional issues, since the existing RET_ON flag is removed
in this series. This approach can be extended to more targets in the
future.

This series is based on top of below qmp phy suspend/resume series and
depends on it:
https://lore.kernel.org/all/20261203054827.511437-1-prashanth.k@oss.qualcomm.com/

Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
---
Changes in v2:
- Included set_hwmode_dev callback change for USB GDSCs on Nord from [1] in
  this series[PATCH 5/9], since that change is dependent on this series.
- Addressed Sashiko's comments[2] on imbalance in hwmode during unbind and
  rebind in usb dwc3 controller patch [PATCH 6/9].
- Added R-By tags received on v1 and dropped R-By tag for above USB DWC3
  controller patch since it has changes.
- [1]: https://lore.kernel.org/all/20261205-nord-usb-gdscs-v2-1-a7902fa88247@oss.qualcomm.com/
  [2]: https://lore.kernel.org/all/sashiko-outbox-236076@kernel.org/
- Link to v1: https://lore.kernel.org/r/20261127-usb-pcie-gdsc-suspend-v1-0-485a08ffdc6f@oss.qualcomm.com

---
Jagadeesh Kona (4):
      clk: qcom: gdsc: Use GenPD hwmode to keep GDSC enabled across suspend
      clk: qcom: gcc-glymur: Register set_hwmode_dev callback for USB, PCIe GDSCs
      clk: qcom: gcc-qcs615: Register set_hwmode_dev callback for USB, PCIe GDSCs
      clk: qcom: gcc-shikra: Register set_hwmode_dev callback for USB, PCIe GDSCs

Krishna Chaitanya Chundru (1):
      PCI: qcom: Keep GDSC enabled during non-D3cold suspend

Krishna Kurapati (2):
      clk: qcom: negcc-nord: Register set_hwmode_dev callback for USB GDSCs
      usb: dwc3: qcom: Add support to keep GDSC On during host mode bus suspend

Prashanth K (2):
      phy: qcom: combo: Keep the PHY GDSC ON during host bus suspend
      phy: qcom: usb: Keep the PHY GDSC ON during host bus suspend

 drivers/clk/qcom/gcc-glymur.c             | 46 ++++++++++++++++++++++++-------
 drivers/clk/qcom/gcc-qcs615.c             |  3 ++
 drivers/clk/qcom/gcc-shikra.c             |  3 ++
 drivers/clk/qcom/gdsc.c                   | 21 ++++++++++++++
 drivers/clk/qcom/gdsc.h                   |  2 ++
 drivers/clk/qcom/negcc-nord.c             |  5 ++++
 drivers/pci/controller/dwc/pcie-qcom.c    |  6 ++++
 drivers/phy/qualcomm/phy-qcom-qmp-combo.c | 14 ++++++++++
 drivers/phy/qualcomm/phy-qcom-qmp-usb.c   | 15 ++++++++++
 drivers/usb/dwc3/dwc3-qcom.c              |  4 +++
 10 files changed, 109 insertions(+), 10 deletions(-)
---
base-commit: eb481524da4687429ede41ac4609b0c1877345ff
change-id: 20261126-usb-pcie-gdsc-suspend-7a99c6b62406
prerequisite-message-id: 20261202100815.3144017-1-prashanth.k@oss.qualcomm.com
prerequisite-patch-id: f5c948bc3aac2330508bf37163b76ca4f81a0643
prerequisite-patch-id: 72edffafbf4a4622bddd0f4c28ecc3864601bc26

Best regards,
-- 
Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>

