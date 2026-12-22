Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797949485;
	b=OwBi+wvTZWxFyvExXq8T85LFJOPFK679P+je1rEljd4VtWroIdZJem+NAqx115ASiwtK
	 JL9NRvx4RIs/r7ZODL8KrXQBkx0g4ryO1kr9ZTqw0DjOFeUCXRnOqjnmUS8xV80UQ3T2n
	 QGAzMNzRnJ43R1g0TIwtmjztFBp61e4hbXbdx7NcND86HDbfyYCus3oAvi9EshbRUdtBa
	 ocVAhK2sXAgL4wiyJ9nj9b3+sPjDcUudVmGDkeOV4oQbBjpQYMDXyBH5jHO0ysO1F9HLl
	 HcpAHuXg0Z+RbnumZ8voJrYkHqO4MbrpFt2oXB36gch3gTIu7iPTDRaCUgsclgZujrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797949485;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Kc2CMFdELNIpcmQ85UizFS5mIiU1mtf3c7IOf+w+HOs=;
	b=X81msFJDZ0HY3w+yBfuILAUOzTiXroyxOhmqGFE0scrx22hs60kalTvxI3NuNPlvvE3P
	 6rpk0lepFoDhUqtxik6AHl73cDl7K9YyU+GLO3wGmjvSzYp/tqmbL3cSttMKoR46FjVrq
	 +/tN7lyoDzkxt6gHRi1I6fZ3JFa7nFYpSrBDK8UpIrZoguSetaOZ8rh44OpMwZZJyFaOA
	 Gsc8pNjNPsjhwnuumUvmstwGP/fSi+JLzPw0do0ZCvxXptIWQ61m90Em1RcUAK4it+45h
	 Itt3X03HhYS6QF8rT5oyRwqru4hd/8Zcf64+1VwWFlxGsUR6uPzftUaO1HNKBQ2SdTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=msG0ZP88;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=F+DglZuY;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFA21606A31A
	for <linux-usb@vger.kernel.org>; Tue, 22 Dec 2026 14:24:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFA21606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=msG0ZP88;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=F+DglZuY
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMELSkj2350578
	for <linux-usb@vger.kernel.org>; Tue, 22 Dec 2026 14:24:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=Kc2CMFdELNI
	pcmQ85UizFS5mIiU1mtf3c7IOf+w+HOs=; b=msG0ZP88pC3caXCbYrAdi2RmwZq
	7Ghq1rZW9f4z62xjOzkHNnhAuqCvuvVvpkNzNjowyGsRmWrqGMPrp9jKV6yZ9Jr6
	NclCzAxq44ElWkXcsoqUFz/s+LwPFlhw6w13Ncf8qcajevRENqW+qM29/jVhR4Ki
	xdp1KuESx9gcZ1evRyJEsHg9qLZJlyuXWAkJxnwc0H0nk1Clw+QJcwgNjXIgyuui
	nuwLJarMstVKsqgFv2gJQFUE0/ROeKxhunrHgWW0ysuM+RW2UZSiKU5DFMCG2Z1m
	puJS2QkObTSBbEPAKFEQsvpSsPm7ixvYVpr4xnJ+UL/LUv/l6AphNbVm/2g==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqbtnk45w-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Tue, 22 Dec 2026 14:24:43 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3bbcb19c339so523221a91.0
        for <linux-usb@vger.kernel.org>; Tue, 22 Dec 2026 06:24:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797949483; x=1798554283; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Kc2CMFdELNIpcmQ85UizFS5mIiU1mtf3c7IOf+w+HOs=;
        b=F+DglZuYBAD4If1AOQITD3kOJhbTZtLG9AVdA/75ueb0Awzl70HzTFZvvNtK5Dr/wp
         jp97JnqQRLe2i5WPv3Ih4YFb5IS9w7P5vi+Ap/u7YjwB8KL8XtQlznPR5szBQGDLmZz/
         yPE0IMrolfydBynlYmut+BlExkcS2gz0p8dckhqMrDw2tacf5LA8aL2F/pwuVB0KpwuQ
         43bChX/dAcOGV7V7ApFpnVT3y80Izl1wkHZHWHifOMpi4qWQhROgITLudwDPQkkwcazp
         zZsDldMHS3UZxoH7vNeXEeLIEriLKBtjrC+fx7R4iZLk/tz/qc8h6cR0ywjQruXuzYv/
         ChLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797949483; x=1798554283;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Kc2CMFdELNIpcmQ85UizFS5mIiU1mtf3c7IOf+w+HOs=;
        b=xmh7dlJtDYfUtXgF6KHjtiN40VwE5WSjGitX77GI0LJ5bWItuVi4vxKeKzDrNRb/Fc
         pxeUMkOA8OgCHE9ejGuZ2fzT0gDZh25c2pIOOyNBRCf2xQxYHUMSAbj5Ve/FIbsZ+SB7
         KX92YiTqBoC8JvznXO6GJm7wW+BJGXlSJ/5pbJwsX36+1ZRCUIYfYlrMmRKwbWOrr+MO
         uXifI1FWZtQ2Ld6MYs402iuXTO3JX5uly98Oy8/Hn1myK9dO+kImc/2hVDBN69AIm235
         nQq/AuV54uDO5SnJzzlBKyWDtRaPxR/kQmYFqyhTAm/QDQPyW3SQbEV64Bo29MajVoQn
         chqg==
X-Gm-Message-State: AB4q+uF+EVNwMfI9ajOk7sz49d4pl9bIXR/q9HCANX9Pzj8U1tMyLCvT
	Xf1J3FxTcSn71Beoqfy4QLZALOPvINrFxPWVbo5KRKxaycth9J4oTV2m2lNmntcDcucnHBtao0f
	QS0TCh//QzSeWWengadfzhw5Qrla/NWWAx+B2Evwaaz9pVI6/O1wxR7y3+pOyg/8=
X-Gm-Gg: AZFdTZcMIpTdLPnDBwPxuoNTICBc5PFbRAdV+jQqGvP37sZizYysxlHP+NBTQMp9Jur
	PmsvZfK3VPXCkEjNquqxZwWYHG7METVw8h7Db2oQJDzSLYvWPEfDJ3QLbzo7gd7YKkDy7dO+qYW
	CYNowszQFC8PNTqadRL1L+sVLEX2LicwDHp3rupU1mxDSfOFGsMvnC9j05A4cGaEMgfjtPwcIxP
	wUmqxCqpy7F1ulLHzsxbbbnFh8GI6aKMgyU4eYUSSn/CAzVJjCNE37HWsts74qkMnFgurx8ceyY
	dkp3JDtOCKJ1Hc5AVcTw7pQtG4gXRPXkLbw7MpEraLc9Q1vqgdOmUZPy7XeZ5PFU/fKPIZr57ug
	vpV8vP/9G1Xv8jWnADKpQ5QyXS4tufvQ6URLp/kjvvP5oZE2bkqx6BE5jKMMxzkggHD2CasGFF3
	nwBRMJKZ09OJsQ0vMZ
X-Received: by 2002:a17:90b:398c:b0:3bb:7416:20f6 with SMTP id 98e67ed59e1d1-3bbbb48b5e3mr1977518a91.19.1797949483278;
        Tue, 22 Dec 2026 06:24:43 -0800 (PST)
X-Received: by 2002:a17:90b:398c:b0:3bb:7416:20f6 with SMTP id 98e67ed59e1d1-3bbbb48b5e3mr1977496a91.19.1797949482739;
        Tue, 22 Dec 2026 06:24:42 -0800 (PST)
Received: from hu-faisalh-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6fb3441asm13124863a91.5.2026.12.22.06.24.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 06:24:42 -0800 (PST)
From: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
To: Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org,
        faisal.hassan@oss.qualcomm.com
Subject: [PATCH v4 0/2] usb: dwc3: gadget: fix request unmap and linearize SG requests that exceed the TRB cache
Date: Tue, 22 Dec 2026 19:54:36 +0530
Message-Id: <20261222142438.3231920-1-faisal.hassan@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261124111321.2731905-1-faisal.hassan@oss.qualcomm.com>
References: <20261124111321.2731905-1-faisal.hassan@oss.qualcomm.com>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: C6l12d7H4Y3ArebVEQn1pN0SNnY4Hw_d
X-Authority-Analysis: v=2.4 cv=UNxIjyfy c=1 sm=1 tr=0 ts=6b2a882c cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=FxsZexizFdCLjwdwYt0A:9 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA0MSBTYWx0ZWRfXwLlBFBPL/u1w
 sDi4sGH0aOawPG50BSA81KNdMWA5yJBQ4LPUou0p3G9fgwtBIo9/RH7B4+cGf0ypXPtT96ldXfJ
 etc2llxSl2+QVkISGFb3AealNs3c3Uk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA0MSBTYWx0ZWRfX2FX3kYScSCrp
 u18TYeYSSLBDjdCvZhnisVz9sm4DZ+steZrLMv/lEFxefazaMgyECsBupWH1Cr3eOT5rskLRBkc
 q1cKOTp7qmi6GyJDEq3QHE6L2TP+vfe6V4HkvJwIcHzxDhftRnkvZbqwGAuQ/Q9DDPJRmrBJhp3
 faXgAjfQxOjr7drB6f/O2jrbZ7M8XpAY0F+Ocx6F+kfdPI/k0Yii+5yb58fiZUi0+AnmbrTnXzk
 YOCPNssZY2YVC6CEw9T2Vjw9vTuG8+2mNnmFi9+Jaad7LQdiSk1/hjq3dISnoDCWjqj6r2opNDA
 POSzqdRCRH1lRkyv4NYYIud4yhj8I3w3SSpSpO8IC2mQ8L+hTRTVzzI2QVfX8gfWRuStzrB0YJ+
 NheoIIrvw/qdvu3Ss5Unx1kN/iULbMq0Tgmch9QVYNKtwIVtJ/oFxmVuQjMbLMyv94jAbkdMfn1
 NJeM0+72o3gM+kqeK7A==
X-Proofpoint-GUID: C6l12d7H4Y3ArebVEQn1pN0SNnY4Hw_d
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 priorityscore=1501 suspectscore=0
 impostorscore=0 bulkscore=0 spamscore=0 malwarescore=0 clxscore=1015
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220041

The DWC3 TRB cache holds at most 15 TRBs per transfer, and a packet whose
chain needs more than that is never assembled. An SG IN request built
from small entries, such as a 1024-byte request scattered over 16 pages
of 64 bytes on a SuperSpeed bulk endpoint, stalls with NRDY and never
completes. Patch 2 copies such requests into a contiguous buffer at
queue time.

Patch 1 fixes a request that is mapped but gets no TRB being left mapped
on giveback and mapped again on every kick. This has been the case since
requests started being mapped lazily, but linearized requests make it
easier to hit, so fix it first. Patch 2 no longer needs its own unmap
condition.

__dwc3_gadget_start_isoc() errors are still returned from
__dwc3_gadget_ep_queue() after the request has been added to the pending
list. That behaviour dates back to 25abad6a0584 and is not touched here.

Changes in v4:
- Patch 1: add Acked-by from Thinh, no code change.
- Patch 2: cite the DWC_usb3, DWC_usb31 and DWC_usbx_ctl guides by
  version and section in the commit message and code comment.
- Patch 2: drop sg_trb_cache_buf and sg_trb_cache_bounced, and key the
  restore off sg_trb_cache_sg, freeing request.buf.
- Patch 2: rename dwc3_gadget_sg_trb_cache_limit() to
  dwc3_gadget_sg_exceeds_trb_cache().
- Patch 2: reserve the Link TRB slot after clamping the cache size to 15,
  so the budget is min(GHWPARAMS4[5:0], 15) - 1 rather than
  min(GHWPARAMS4[5:0] - 1, 15).
- Patch 2: stop the SG walk at the request length, as the TRB builder
  does, so trailing entries cannot trigger a needless bounce.
- Patch 2: note in the code comment and commit message that the guides
  state the rule for IN endpoints only and that requests with an SG list
  mapped by the function driver are not bounced.
- Rebased onto the current usb-next.

Changes in v3:
- Add patch 1 to track the mapped state in req->mapped and unmap
  unconditionally on giveback.
- Drop the req->sg_trb_cache_bounced unmap condition from patch 2.

Changes in v2:
- Linearize at queue time so allocation and SG list errors are returned
  from usb_ep_queue(), and restore the original request on giveback.
- Apply the workaround unconditionally instead of using a DT quirk.

v3: https://lore.kernel.org/all/20261124111321.2731905-1-faisal.hassan@oss.qualcomm.com/
v2: https://lore.kernel.org/all/20261006172254.1058992-1-faisal.hassan@oss.qualcomm.com/
v1: https://lore.kernel.org/all/20261004031445.1450196-1-faisal.hassan@oss.qualcomm.com/

Faisal Hassan (2):
  usb: dwc3: gadget: fix DMA mapping leak of requests without TRBs
  usb: dwc3: gadget: linearize SG requests that exceed the TRB cache

 drivers/usb/dwc3/core.h   |  10 +++
 drivers/usb/dwc3/gadget.c | 150 ++++++++++++++++++++++++++++++++++++--
 2 files changed, 153 insertions(+), 7 deletions(-)


base-commit: d6ed2c3c5bb60dc173b2edf38044695b6aefedd2
-- 
2.34.1

