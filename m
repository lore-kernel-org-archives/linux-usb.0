Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798395788;
	b=PuJrtNiVJxj7AxWef+HtLFZCDfsAdHKq1JbCdcALEAy1SOyQGUqGYiW/cqslSqr90sda
	 unm5MH3Sl8+RmZuKowtQkjnXCgMKjlWh3qyqnMpfndTF486Id54dB8bYCqng6hEjmqSHu
	 ltRBEeqefIIlprFFU0vBX9xXIe2Y83bQIYEFNfEWp08s941PhACmzrGRLn4TnKuNOXun1
	 hSszkVqN17ssT8mcuD7EWWq2rdPTrh8d0RF3uIoTJt4CQp9VLSMr+Ih9ADCDbxR52i7Cf
	 QAXpwo64wbr72tfq8za5zT/L67YJrHootBPyzXS2AciFad3XMzx+MlCDUmbQxX6gt5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798395788;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Ys2DGJFDove2O3N+KvXtJqX1GpvKzSDGF7Np+szKHoU=;
	b=EiEwh8PX1l8tiuIveZ/gdbVoNNFRburHsQbDTnVlE/aCAsp+oymTDDCx+pWuBo5JrjG4
	 eUpriNgeva1VVJL+g8OuZwJMpMW6mW8zeoJjER4jDkoMUef8wkrgW6kAwKaJArU7ercqa
	 rMbuGRCYft1WyXF7E9bMfE1KgoAWXR5SzcqzqzNBRhouLfKWSXHZY/ww86khMKAiiyHx8
	 KeXcERbzXKPXlC8SIb+mi7IdoHv1w1CIOU4Ty3j8qvFHuqJgvXmUwJOcRZdXwyHaCTxUR
	 ptY/AD2Fv/PHuf1hbZrYc+4hGzFWDELYJw6QuMUMXLVNjN92KWikETZ7976KQGeBKQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oWz4yjcG;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QiCM18nI;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22FD0606A31A
	for <linux-usb@vger.kernel.org>; Sun, 27 Dec 2026 18:23:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22FD0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oWz4yjcG;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QiCM18nI
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BRBn1Zo1200646
	for <linux-usb@vger.kernel.org>; Sun, 27 Dec 2026 18:23:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=Ys2DGJFDove
	2O3N+KvXtJqX1GpvKzSDGF7Np+szKHoU=; b=oWz4yjcGtdfiNwnJHF8mVfvSTf4
	7pMm8t4Axf1egrehuvDn4BQ/i1+Yyn3aOe6yP2SzgK0JBMuCjtWgC/TQN1lWDn/z
	JPT1+OC/kjlgJf1hdz6nbandmHF2JpaimQOZgVGdkGiSizLBQGgZ/D7xkldpU01R
	ey2oTL6FHfJjwJGe9djxHTp3IkU9WZ6PgGJivZU9pt/aG0Z5cTTAmlj2NMohb1uL
	6SuNOKts6+8ej2tL0X0Eh2kxojyPRBmbbO3B8Q6GyL8SrtqY7LDdJIJf0FWRLZ1S
	oo1drkZuULzHW5dIeSOoE08fwKE4A0gWgDtdPdwVEOCRl+ycGJnOOy6k+QQ==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt4wh30jh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Sun, 27 Dec 2026 18:23:06 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-389fc8cd3c2so6868131eec.1
        for <linux-usb@vger.kernel.org>; Sun, 27 Dec 2026 10:23:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798395786; x=1799000586; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ys2DGJFDove2O3N+KvXtJqX1GpvKzSDGF7Np+szKHoU=;
        b=QiCM18nIghA4Iie1WgEM9cGZ7etVjBme3KIUZ39Z3cU1Rs60C63kU3aQ3mCCREGdIz
         91Y34jgoNu8PFHhTCmCpW96HpCJ3kdlyhhtATm6DlQi17mViU5WWiA3BIAk7dNDMgKVL
         lGNJniTnpOr02dwZ0+hQAD1EJYFouL1tDZPn43c+MEnMsElR7SKb7SpL0NkvjqAYSdgg
         yXBdAerSB3OR8ZlxZovwkMlmaNNv4B5hF78Qrjop/zUtvLiStBujbYt/895lClT6Mof1
         bFwz7pyA+/ELx0wjaPQZvOmXyYAi9GGPxri/ZDuKt31Lt9IFvzbiGFQ8SzRBM0mRlIzz
         L4kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798395786; x=1799000586;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ys2DGJFDove2O3N+KvXtJqX1GpvKzSDGF7Np+szKHoU=;
        b=kdLZP/DdvCrOyv0O4D8t0h76dciA1MqWDk2+/7n5d2Q6SeKTMIQhPf3A+aKoArzb2J
         VaPUX6D8DRGCI9oq4lXsHbTg5i37P4Ulkhe6etcVQbqec1qzDOJ84/Sm5Lo1eD7Xqf1x
         WtqYxdJlarDgX9qDvTEZSCJdFtiGOrdRnaDjTaCvqEC/y8/DB9TkCAi7RFb08y3BPAiZ
         OGS3sA6QxW7RDJn/dI9B9pDNE6tOpQRwx3aKLKYFc5X6eFgIpR1Mrd6kM+9Jgr2J2jkG
         A94spmlRFduUmcfOcNr7YXpNNSkaJKlLUzL4OMv/aSS46rMLu5fTWttQWL+e5tlakD6T
         vKpw==
X-Gm-Message-State: AB4q+uH3LcwBJ4Y9LgbxPvH+wDafktrUsbk0dCb6Iikshb7u8JHVyAlb
	t+YYhzfI59GvcRvKkY7z+4RuOTJ9298Mp78FcO1ywLZ+kvSibj+gS/DbXSLaiSbIcW2m75gXaaa
	iiFMd0Bu2RVqXgCrlgW0WVTYo/PRsjQ3Wh/7Czul9BSHl4SHXuuxecI/9wApo53Y=
X-Gm-Gg: AZFdTZe08oQDFAGSibc1ONb6KWq/2MVVK5ySQeJZnP2VHipVcxyX10FxWsFdvLNyfFv
	20kHCEPkWnBJcg/4Ev/MzGdE8japfuGHpq6hBta2gvDFKA/URP/RhpyfxoqD5G5cvX/uPHrgPvg
	019gOUdXaYkd9bY1FjqxXlwTvNtf7gApQAHwfzXYTuh2k/OKSoyH/CSx4zyuicq5AC5+3EwDaMI
	gAUAiIo00lVVhEVIOF7Yamfayz3lu4SE8aUZo7922pjCvljeNcdomCLlpqgeOjbK+an7smcq9Te
	bGrMYDVV4IahubK3qMiVIjivEkIQ/DSPSYC5JjDBFKeDMkY8jcTL7twnIXOrQNmVa3KAfGKwLsS
	IdjnCtJxPYMhwL9ZQNb++3PUJNYD9+rmkB4xao7mUy7VB66mKuQ6mw8jmdoWRfDylmqvljuJ+fW
	un69WKo8cuWTnYmAfN
X-Received: by 2002:a05:7300:80c8:b0:38d:ae9:2fcb with SMTP id 5a478bee46e88-38d0ae936ddmr20645564eec.26.1798395785658;
        Sun, 27 Dec 2026 10:23:05 -0800 (PST)
X-Received: by 2002:a05:7300:80c8:b0:38d:ae9:2fcb with SMTP id 5a478bee46e88-38d0ae936ddmr20645542eec.26.1798395785134;
        Sun, 27 Dec 2026 10:23:05 -0800 (PST)
Received: from hu-faisalh-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb472absm84337086c88.8.2026.12.27.10.23.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 10:23:04 -0800 (PST)
From: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
To: Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org,
        faisal.hassan@oss.qualcomm.com
Subject: [PATCH v5 0/2] usb: dwc3: gadget: fix request unmap and linearize SG requests that exceed the TRB cache
Date: Sun, 27 Dec 2026 23:52:58 +0530
Message-Id: <20261227182300.1387428-1-faisal.hassan@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261222142438.3231920-1-faisal.hassan@oss.qualcomm.com>
References: <20261222142438.3231920-1-faisal.hassan@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDA3MyBTYWx0ZWRfX7kO+xVJcuDxM
 el1vkxoAppjhpwgLGW4DYyN1+fI7yrVuPPRUDgjc6+gyrbXw85sYueii7nGhQ4xdR2hHr98AWIf
 mLtxMsdAJ5AoT0RhkMgT2BWs9jEsW2D0KhZjoz/t7IWZdGqzt1SksPQLpYT43cxdGU/zDHAKGEk
 ghwhAY8Mt2udYboteY3w3/ZMEZTUrY4d18WocCnu9czU+vEewFglG4LnCIeAYeKnuzNachII39q
 koGEUjL60ojpQWLCV2XG1SXp2WJKYdVwitVn8qE86DV4B65TeTD2X1w6PHx2cixudzoi4KfumqN
 4TIEYEUzEWpkRsfPD5lIpGFqJzUq/KzR7ucU9t2Lwk/rueXmVpKxQYJCuB14uMkdVcMtAPkdam2
 JgIs2PVOZNpF/QWdJIHoI/SV/wnqt9TcW+c8fwf1xoE7YGokvF8EAbMF4XnJYcAwAaJQ0lLOuHR
 Xx3pMdSZPAtmyWmVQzw==
X-Proofpoint-ORIG-GUID: Kg_p139VOBdjOR96wKWY8d_lm1X8pJo8
X-Authority-Analysis: v=2.4 cv=dJkzC+Zb c=1 sm=1 tr=0 ts=6b31578a cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=UTwwdyBykExwjxJU-YAA:9 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDA3MyBTYWx0ZWRfX6Rc2V+9npzmo
 NlNbFfcBj90HcHZXyz5FJ9tyFv0SzyukKAGBrCjKbkV6vH2pr0WDMEbsecseE8oC4EqMYiPq42x
 HLiTKYJfM01fgkHkUzC/CiWZI2KkSEw=
X-Proofpoint-GUID: Kg_p139VOBdjOR96wKWY8d_lm1X8pJo8
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-27_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 lowpriorityscore=0 clxscore=1015 spamscore=0 phishscore=0
 priorityscore=1501 malwarescore=0 impostorscore=0 suspectscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612270073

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

Changes in v5:
- Patch 1: no change, Acked-by from Thinh carried over.
- Patch 2: replace the per-packet subtraction loop in the SG walk with a
  single boundary check and a modulo, so the walk stays O(num_sgs) while
  dwc->lock is held.
- Patch 2: reject requests longer than the 24-bit TRB size field with
  -EMSGSIZE instead of queueing a truncated single TRB.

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

v4: https://lore.kernel.org/all/20261222142438.3231920-1-faisal.hassan@oss.qualcomm.com/
v3: https://lore.kernel.org/all/20261124111321.2731905-1-faisal.hassan@oss.qualcomm.com/
v2: https://lore.kernel.org/all/20261006172254.1058992-1-faisal.hassan@oss.qualcomm.com/
v1: https://lore.kernel.org/all/20261004031445.1450196-1-faisal.hassan@oss.qualcomm.com/

Faisal Hassan (2):
  usb: dwc3: gadget: fix DMA mapping leak of requests without TRBs
  usb: dwc3: gadget: linearize SG requests that exceed the TRB cache

 drivers/usb/dwc3/core.h   |  10 +++
 drivers/usb/dwc3/gadget.c | 157 ++++++++++++++++++++++++++++++++++++--
 2 files changed, 160 insertions(+), 7 deletions(-)


base-commit: 190437dbf86ed6ae20b8d57d45f9c559c49abfe9
-- 
2.34.1

