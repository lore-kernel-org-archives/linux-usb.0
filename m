Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796618497;
	b=g56HdeMkwzd7AaNQnLcMNUI62bmOluFbtSgINoRY0Q8OYjAn8BuEm1Dn9LU/QTFkam8r
	 cWPVrODZPz0Jy4x6zuKinseI/PhXhmhjGnUEI4Th9m/fcVKgz9B4iX47ydHH/53o36XRN
	 4FUWhvNmUtwrJirzWxrv7veTDQpgiqhi61CaBpRsngg2Dxhc26tONFPJ6W7qB7teV8RQM
	 +vIfwbU7lgmSBo6qYdgdkHxnEBWBuAo4Lltwnoa21ytdbk6KV0ssrv95XHE0HDjRxHsh/
	 2/VRZPxNbNH/IyEpbiTz9khspEPDMd6FUdBbzuc4SUjFU4FrMg8rcCpYfdxqCdtc9hQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796618497;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=UkQeQHMxbZg8evQFlgQ/zPTQlSA3guW+jJTEX3ToI5A=;
	b=nyMmLBjbs8Avgtvf4S9s7za9hphbswU/tVitG7QQKZkFqPWdPyelWuB+T7AlGlJVD/YP
	 7uToMqvzQUX2EkhRd5kMmyJ01vhdHZWmPq8xSVPHnL+rwybIZihNQ07xoyuRYgHu95MlZ
	 AAKsXrytt29uJ2IOIA8bToygcfCTqwk7IDJxmrS3iw2KkB3gQHHaLd88ZtK22k0SJLyD4
	 Oux53iAXIN3UIu8rXqlCNnLhZAaPWZBVpl8wh16Mh+4JhfKz3w0OFLICVsnLHXJ2hVa4D
	 1VzOYlvVpF6wdOjjgMrWielHCahrggyx1PxpcoVlkCgdcoqDxriKG1SSK1E3L12Ss4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ckbwsrkC;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Dv3fLJBy;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB24B60A2616
	for <linux-usb@vger.kernel.org>; Mon,  7 Dec 2026 04:41:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB24B60A2616
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ckbwsrkC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Dv3fLJBy
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B746Nih2575164
	for <linux-usb@vger.kernel.org>; Mon, 7 Dec 2026 04:41:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=UkQeQHMxbZg8evQFlgQ/zP
	TQlSA3guW+jJTEX3ToI5A=; b=ckbwsrkCS3M0oEeqD8nu7CVKxAHirkp+P/uLY0
	6sx9TNIlh1g6bSbBDLWAoHSa9d0sHaTs6142oZhhOPjtcoBPegtOelOZiOdQx/I5
	ds4inbDnHMYePAYQvHJVC1yDZiufaNg9Z4bvETG8siNUde2lb5mUgcdJflJaswZN
	I78iZvWZ3r0iiFq4yq5aaHjLM3frkQ1ANVmt+4HiLRW4D6IjjkujihGq2baZByqd
	C46MkjYrN4DXSr4bvpcLWhGOpxya84LqQAj7V2lFpSx6APfE3kkhcPPek/5isUmp
	Ia46P7FSDJJ8nwJXk2K6V2JK2WSj9g2ibUkkVewWR2p/HNhA==
Received: from mail-ot1-f69.google.com (mail-ot1-f69.google.com [209.85.210.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbpc5hks-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Mon, 07 Dec 2026 04:41:34 +0000 (GMT)
Received: by mail-ot1-f69.google.com with SMTP id 46e09a7af769-862a5ad18d0so3111919a34.3
        for <linux-usb@vger.kernel.org>; Sun, 06 Dec 2026 20:41:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796618494; x=1797223294; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UkQeQHMxbZg8evQFlgQ/zPTQlSA3guW+jJTEX3ToI5A=;
        b=Dv3fLJByMPWX04NZjkjlVmZQWi/nshH3c5zpve1t3tdClZdwbKekfvzCAx7E0uCkFW
         nryTxfWcZbUClqk2/5UIcJVUr+s6uvuuZzVp+QIPrTqjASl60RM9j++CzertK6sCyEsk
         gPk5XhjAxpkDxcPQ37WJJyYRsCVQbaKSkVtUkJ4q1G53WiUgw/oQIrLFfz2g8aUsHZfs
         WwOdWBa2DzTZvB6qreuJTcC+ZFOMckwKS5BRCET+yQGw6vHHia9DWl3bg+tLa4fHZoBl
         vR/Hca1oxgKin68mqYdJz3TDGPKU3eo3r72PEh9w6J6J9HDu6vGboSCpJs6yuth/jzxR
         tQZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796618494; x=1797223294;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UkQeQHMxbZg8evQFlgQ/zPTQlSA3guW+jJTEX3ToI5A=;
        b=vH0gQAUmnV2v9pZCAbZs55ufhqvuwgXb4QjFLgxB1yX4No+i/dPWrFdq678waDzxjP
         fcUfQD4r1mePsbdz1NW7g7PkviJWTRM63Q/UASXU5swgC40r1u5XYHH0cD2QyNjwq+pb
         u9IJOYSWTcncR1fLegQcxNzhUeTzmnEETulwIUCxXxczL7pT6wHksEQ2jyCqc7VsiLUs
         viAhLgi0q9LHsP21zFm29MX+yLT8HpyiFlC8XqnuHG5oeLx8YNhLp6sP5Y/FSHkpeT0/
         5aMjvQa67cBmakORZUQ9IYQSR66N33jDOlkRYmtl8VWj2SB9vkYjJAJgD4EmGYo30/fD
         WctA==
X-Forwarded-Encrypted: i=1; AL+hErF8QhlR0d+vczM/2KB7HF+rQw3rdlN+tLksE97aKefjjjj/Bpj8KsDdN04gm2exLjGVoKvkaXUnW8s=@vger.kernel.org
X-Gm-Message-State: APuU4Z8n5/aTcuYk0SR8RLu5HqB7WR9jWakl+TOgWE793YWaN84M5h7P
	bo8GndnMcKfTTypYUBomNEx6pTcHOqDwFkHcdVmn7aGNYgirj5GBQE2MV7A1DT4LrWNYVU+ue6x
	yOKZ4T6BBdTc3M0JJMiDFPgPyYoP5ON6Jk79Y5tacCqgD0xN/cO4e+8txmtWnXUQ=
X-Gm-Gg: AZFdTZddDKm3rtMu8xleYykx44XjLsMjDez/H2TrsyaEIHR9XRJvAJ3Rzj6dJYoh6zC
	jOVtyUC4HLznZtg6hFJ+K0/xN/XlTbvuYo4d75gMRRvCysL1HSyeORmb4+t2z2ybpU6Ouxw+e7/
	mk/hv7zvExBgq3txVWrc5sGi40Jwspw/D2Ji5bcBC6lIxtrsLuB8qQaTVE1ZCNdD6bLikfhZhWc
	Gyl1/O0W2GLV1C1p17LquXoL9yVsEeVGTPGZ8G2u1eRC7Q7dKn+uHapFkmnZEal/wiKhv/FcT1X
	gyQvHFDw0OoDTW8iFuJ3run2k18+FKjec8zTm5J9nTHJbOcqcFQVyoK1dVKOpliQHQUhngPJwdm
	NL5fWBW1lBbvIpxqJ3O0LCJU/jWVpAzgxavD/IGIUKOuTJLGpKCHWGggwvvcduDE4xUFmG7v8I2
	Ir1AUWJ+1qc1Qm+VvE+86APvY0Mnw=
X-Received: by 2002:a05:6830:2b0f:b0:862:cfd7:747 with SMTP id 46e09a7af769-863f89105a9mr10133441a34.2.1796618493868;
        Sun, 06 Dec 2026 20:41:33 -0800 (PST)
X-Received: by 2002:a05:6830:2b0f:b0:862:cfd7:747 with SMTP id 46e09a7af769-863f89105a9mr10133426a34.2.1796618493357;
        Sun, 06 Dec 2026 20:41:33 -0800 (PST)
Received: from hu-eserrao-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8313082sm9673591a34.16.2026.12.06.20.41.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 20:41:32 -0800 (PST)
From: Elson Serrao <elson.serrao@oss.qualcomm.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Rob Herring <robh@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org,
        Elson Serrao <elson.serrao@oss.qualcomm.com>
Subject: [PATCH v11 0/5] Improve Qualcomm EUD driver and platform support
Date: Sun,  6 Dec 2026 20:41:24 -0800
Message-Id: <20261207044129.1730979-1-elson.serrao@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAxMCBTYWx0ZWRfXxABquHA2CXAZ
 WDfo4pvpTh5I6zltoKoiEGeW1D0et5g78LQr3epwJd2YAU/nEf2fUC5AtbMKyRf+vDIb7kjvKRK
 8ep4hB9OMZj/XcXcYbgEzn7Js2ff0u8=
X-Proofpoint-ORIG-GUID: zS0fUjbGP5SOcdgxmeb9s3CrwsMSb7Vi
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAxMCBTYWx0ZWRfXzL3+3JUFIqIV
 FJkE8rp1DDCMJnHqvpksbODmJq4BsHKPo3TU5T5XRyMqDZt9bgx8kQmfR26W9Cb7tOOFwuEQ5r/
 QWObgJ3XxCDRoyg6T6D/2quywJehU+FM/9fdnkvHNlxrifmpCUtK7379NQiOOUobMtoP+ivDdJP
 w/D+k8uho6eRG9H6Lji+8k6k6eAGrfm8yg/sQOEJYxFjxuY8FtsaYn/Wlb5jd++UoI6a745Oh5B
 /uQMj7Zi6GrkH5ZN0/56cBjm2JEU2dAJ+6XfkqcVrBO28bKwiRib7F/n+V0XHJsqN8qesZV8O+r
 yZphuO7wKr3nmhRt0aXO8bQzh8rw6oUrWTwDHyBzjwYmlUuLyHav3w6aVhTZLC6GPOmc4+7glWR
 5uWokVPku4ypDSZSNpAYCjCXMFrDPg647CZNtC+JcCbIV3Deo9TgspuB5s/eYJGtR8AamBCYcrg
 liw9FXYgWmp9qnbwwew==
X-Proofpoint-GUID: zS0fUjbGP5SOcdgxmeb9s3CrwsMSb7Vi
X-Authority-Analysis: v=2.4 cv=BI8mP1QG c=1 sm=1 tr=0 ts=6b1638fe cx=c_pps
 a=z9lCQkyTxNhZyzAvolXo/A==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=ERjYtZ5AUgAkmTk4-g4A:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=EyFUmsFV_t8cxB2kMr4A:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 phishscore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 bulkscore=0 adultscore=0 impostorscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070010

The Embedded USB Debugger (EUD) is a High-Speed USB on-chip hub that
provides debug and trace capabilities on Qualcomm platforms. The current
EUD driver, however, lacks essential hardware resources such as PHY
references and support for multi-port configurations. This series addresses
those gaps and introduces the necessary changes to enable EUD support on
Qualcomm targets.

Below is a high-level block diagram showing the EUD and its connections.


			              EUD Block
 	                   +------------------------------+  
			   |                              |
[Conn-0]-->[USB2PHY-0]---->|-------- Path 0 --------------|-->[USBCtrl-0]
			   |                              |  
[Conn-1]-->[USB2PHY-1]---->|-------- Path 1 --------------|-->[USBCtrl-1]
			   |                              |
			   |      +------------------+    |
			   |      |  EUD Debug Hub   |    |
			   |      +------------------+    |
			   +------------------------------+

The series has been validated on the Qualcomm Dragonwing Q6 platform
(RB3 Gen2 board), confirming successful OpenOCD connectivity to the EUD
interface. For detailed usage instructions, refer to Qualcomm’s Linux
kernel debugging guide:
https://docs.qualcomm.com/bundle/publicresource/topics/80-70020-12/debugging_linux_kernel.html#debug-using-openocd

Testing feedback:
 - Konrad Dybcio reported running a slightly modified version of this
   series on Agatti with no obvious issues:
   https://lore.kernel.org/all/8d4f10ef-602c-4e1e-9711-443a5f3fa7f3@oss.qualcomm.com/

Regards,
Elson

---
Changes in v11:
 - Rebased on top of usb-testing tip. Patches 1-2 of v10 are already
   merged, so they are dropped from this series.
 - [Patch 0001] Power off the PHY if the tcsr_check write fails in
   enable_eud().
 - No other functional changes. The remaining differences are rebase
   context only.
 - Link to v10: https://lore.kernel.org/all/20261123182847.143892-1-elson.serrao@oss.qualcomm.com/

Changes in v10:
  - Separated the DT patch from the v9 series. This version contains
    patches 1-7 only. Patch 8 (the DT patch) will be sent separately.
  - Link to v9: https://lore.kernel.org/all/20260929213513.2401005-1-elson.serrao@oss.qualcomm.com/

Changes in v9:
 - [Patch 0002] Initialize port_idx from the hardware EUD_REG_PORT_SEL
   register in probe(sashiko bot).
 - [Patch 0003] Fall back to primary if the hardware-selected port has no
   matching devicetree path.
 - [Patch 0004] Add missing of_node_get()/of_node_put() to keep the fwnode
   valid for the lifetime of the registered role switch (sashiko bot).
 - [Patch 0006] Avoid mixing goto with guard(mutex) per convention (sashiko bot)
 - [Patch 0008] Reorder eud_con label references alphabetically(Konrad)
   and extend this routing to newly added sm7325-xiaomi-lisa board file.
 - Link to v8: https://lore.kernel.org/all/20260912225301.3396556-1-elson.serrao@oss.qualcomm.com/

Changes in v8:
 - [Patch 0001] Require '#address-cells' and '#size-cells' for eud-path
   nodes to address Sashiko bot feedback. 
 - [Patch 0004] Set path->curr_role before forwarding the role request to
   the controller, as it reflects EUD's view of the role rather than the
   controller's outcome. This also addresses Sashiko feedback regarding
   EUD hardware potentially remaining enabled when the controller fails
   to complete the role switch. 
 - [Patch 0006] Acquire the lock in different execution paths to avoid
   potential races.
 - Link to v7: https://lore.kernel.org/all/20260831030147.1500616-1-elson.serrao@oss.qualcomm.com/

Changes in v7:
 - [Patch 0001] Explicitly disallow the legacy ports representation for
   SM8350, as pointed out by sashiko bot.
 - [Patch 0004] Simplify fixed-role handling by relying on dr_mode directly
   instead of an indirect USB_ROLE_NONE check (Konrad).
 - [Patch 0008] Squash the Kodiak EUD board endpoint remap into this patch,
   as applying it separately leaves the OF graph bidirectionality broken.
 - Link to v6: https://lore.kernel.org/all/20260811213610.2956147-1-elson.serrao@oss.qualcomm.com/

Changes in v6:
 - [Patch 0001] Fix oneOf schema to properly enforce mutual exclusivity
   between 'ports' and 'eud-path@N' (sashiko-bot).
 - [Patch 0009] Extend the eud_con remote-endpoint fix to
   sm7325-motorola-dubai-common.dtsi and sm7325-xiaomi-taoyao.dts to fix
   "not bidirectional" DT graph warning.
 - Link to v5: https://lore.kernel.org/all/20260803031534.2942628-1-elson.serrao@oss.qualcomm.com/

Changes in v5:
 - [Patch 0001] Add a compatible for a SoC that supports EUD over two
   ports, restrict paths based on SoC hardware, and improve the commit
   message [Krzysztof/Dmitry]
 - [Patch 0002/0003] Document error codes in ABI doc.
 - [Patch 0004] Zero-initialize the USB role switch descriptor [Peter].
   Add a dr_mode check to handle cases where the USB controller
   operates in a fixed role without role-switch support (based on
   internal testing).
 - [Patch 0006] Drop eud_disabled_for_host flag and control EUD based on
   device role entry/exit [Peter]. Allow EUD to be powered on only in
   device role and defer enablement in other roles until the port
   switches to device role.
 - Link to v4: https://lore.kernel.org/all/20260501170635.2641748-1-elson.serrao@oss.qualcomm.com/

Changes in v4:
- [Patch 0001] Restructure the flattened ports representation to a child-node
  based model.
  - Preserve the top-level 'ports' property and add per-path child nodes,
    so that each role-switch path is described using its own OF graph.
    (Dmitry).
  - Link to the discussion leading to this design decision:
    https://lore.kernel.org/all/20260324172916.804229-1-elson.serrao@oss.qualcomm.com/
- [Patch 0002] Use explicit port names when selecting the active EUD
  port (Greg)
- [Patch 0003] Use a scoped iterator when looping over child nodes and
  drop redundant EUD path validation checks (Konrad). Preserve support
  for the legacy top-level ports description.
- [Patch 0004] Register role switch per path and forward the role switch
  notifications to the USB controller.
- [Patch 0006]  Add host mode co-ordination based on the role changes as
  per the new design and drop the custom API that was used to get role
  notifications.
- [Patch 0008] Described the UTMI path as a child node with role switch
  capability.
- Link to v3: https://lore.kernel.org/all/20260309203337.803986-1-elson.serrao@oss.qualcomm.com/

Changes in RFC v3:
- Replaced the per-path (eud-path@N) model with a flattened ports
  representation based on the feedback.
- Added port@2 and port@3 to support dual-port configurations.
- Removed the EUD-local 'phys' and 'usb-role-switch' properties since PHY
  and role-switch information is obtained from walking the OF graph.
- Updated PHY discovery logic by fetching the PHY from the controller
  node/fwnode, and exported a new API for the controller to report role
  changes. The dwc3-qcom driver now uses this API to notify EUD on role
  transitions.
- Updated the DTS structure by moving the EUD-to-controller port mapping
  into the base SoC DTSI, enabling EUD by default, and adjusting all board
  DTS files accordingly, including adding the usb-role-switch provider
  link on connector nodes.
- Link to v2: https://lore.kernel.org/all/20260126233830.2193816-1-elson.serrao@oss.qualcomm.com/

Changes in v2:
- Improved commit message of patch 0001 and 0003 with historical context
  on why EUD worked without PHY references on single-path systems.
  Expanded the usb-role-switch property description in the bindings file.
- Link to v1: https://lore.kernel.org/all/20260116232106.2234978-1-elson.serrao@oss.qualcomm.com/
---

Elson Serrao (5):
  usb: misc: qcom_eud: add per-path High-Speed PHY control
  usb: misc: qcom_eud: add per-path role switch support
  usb: misc: qcom_eud: improve enable_store API
  usb: misc: qcom_eud: add role-based EUD control
  usb: misc: qcom_eud: fix virtual attach/detach event handling

 Documentation/ABI/testing/sysfs-driver-eud |   3 +-
 drivers/usb/misc/qcom_eud.c                | 330 +++++++++++++++++++--
 2 files changed, 304 insertions(+), 29 deletions(-)

-- 
2.34.1

