Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797949490;
	b=HoPMAKN+TFsNLdGnkOe7qQGGguHZFcnU5NqeSrS7LGL+p9DW/rMObbvHP3xae5nyPKEE
	 jYb63zkuooGMpPvlo+FDirH2VCYekyos5wf9PMsKyLDMr4ToKprWsw8zjzbg6490GzCku
	 2JXvqZU3kyF+MeqPl0BLz2Fhd6KhhPMcYANFHIvDP7yXS39E9Rd2mODJHybrlME5ON/Df
	 YfW7e2JzYZvtSxp75C2PU2bigMtqnMU63wUP+TRE9GxQlPZKvWgjUUBP5eC5WlZQSOmnp
	 4xocqe/r5wbbpIfUTXzbgLrdmLkcS/C54R8mVHuXWNKnSbEqzIK+pN1LOlO7Csby2iQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797949490;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=IrJ9Fih6Ceyq57cG3rpDC++S+1GjcerwYAbTgqUuHb4=;
	b=xk167NKc8/w45d5Wmhq++oUVrZx0DPbJgA94SEfCkYbZCovESUV9xN3XEdpio0+vDpXq
	 h29SF2iBo+ddf7dRtROHT5AKroLUXfpioUVaNZcdvEwdi3tmA7EqLepd++FufcVYIrZdc
	 iKW6lEP5bX0YkXG86ZQK10wE/ejpQF/g5/MVT5+ZL+2fdKTmO3MiokroWqUDtG8BuI2Bn
	 8giMZhuxXCkGsZz9NZhAAe9AmU/FeXag6JoIllcqvRHYEHwEDobjB7W64EN8FjvGOldCM
	 zRDQCE7h6ePC0goyHx+RtcAlzkmRF7eflNwcWV9Nn/LWVNSqti7uagZm2Zxs7WnJ1vQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VVBOtU8i;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=H4XIaF3B;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69656606A33E
	for <linux-usb@vger.kernel.org>; Tue, 22 Dec 2026 14:24:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69656606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VVBOtU8i;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=H4XIaF3B
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMELUZG2665134
	for <linux-usb@vger.kernel.org>; Tue, 22 Dec 2026 14:24:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=IrJ9Fih6Cey
	q57cG3rpDC++S+1GjcerwYAbTgqUuHb4=; b=VVBOtU8iXXMki9QbnU0oqPklklT
	4TTqVcI8aag2dm7zhAaN7476VH2+7E5UpRVjptxL9iUplWOFyqgluEokyJvg9HLi
	/XyhY5OmTZpWbJcxABifplbawtFdzoklhjbOzYI0xruMrOi05GWJFn5P0U01l8zt
	hsmp+RbnrGqmixUqsRLu8N92NvHZMOonXgWXZrpJKyfujJ2p2dZnPJ32yLS0UFG1
	VNVcCSB3eam3ihiL8HVjXMdzphXVrMYFNvgAsrSxauLom9ayWyYOzw54kDPsUhdm
	d01IDkK/GIEpxePjmL8Msdofp00REzdWEcHdyVTX+a57Hmx94MtKE5bKU5A==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqr308jpg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Tue, 22 Dec 2026 14:24:49 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b9c4f48a79so978024a91.2
        for <linux-usb@vger.kernel.org>; Tue, 22 Dec 2026 06:24:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797949489; x=1798554289; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IrJ9Fih6Ceyq57cG3rpDC++S+1GjcerwYAbTgqUuHb4=;
        b=H4XIaF3BBLql1KPklL4VYLp0+4ffRYqyLvDVUtW2cIVIiEUFgkVsBgrQpdX3HqJfpk
         v3cRn2MIqmz3EbfuhWNEM3BNH085VixYzI0TSORqga6NgZ26mUY9B+n2kR4HgIqVQaM0
         ifGhhziGvGuAvmmh37i2mVHrQ2PhPkHanze7lQufv5Y7xkSZDrno2Z6E2op70Mz3UY3V
         nbt0NbeMRoRISi4rzi3LUmFPkgphJriuASnfhSn/jJZIvjvzvuJHFryzfQHXU9hh73fF
         GuGpeeA4d3RbTKwpOXDhS4J6HbTghVaFWubEcsaegczPlUR/Ef/2zKfDOU+SsGAnEoyX
         2tyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797949489; x=1798554289;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IrJ9Fih6Ceyq57cG3rpDC++S+1GjcerwYAbTgqUuHb4=;
        b=ASqDin8ApFtaT5Ycxz93RB0J6p2Ja6Y9Rr3yuyM8/mr2Ov3ytUb/zSkG4UE+Aeq/G8
         Vh3Cq1B4PDYEAph7GGwWBKbViamipcURu5wSSUqjxjdTLG6SzbJBK5xdgrRNtU9vYAp2
         ZlpD0CE3k93DMvy4b5lwhzmdvq2Wcs20+8GcANFc3gAcDEM8654lQ/Y5cEKmbmkFF3Ob
         0FCeULPmSdJ4qRV7nPR6n90EslZfV/5sC6ATCf7kPY03t3mDHaXcyz1rLir4G4G5Nkng
         SxjQULe8vGEWfmVkwK/eW5zrj+btJ82uaXHlXRsP05aT8TCyGsFDf5pXv2A3g1IJpv65
         2Yxg==
X-Gm-Message-State: AB4q+uGEfe6zMJLuvX3PjvExrYDT3d1kFlWvWUwlj2AwnfxmUD47yrO3
	ITFtglA3cj5ls2uDXwdM3GD8vhi96bzKDRIT17haz0Ng59t4pTCTMutQy5xbjGQkyaKKisKSUAH
	pRgfar2ovR8Gcp6/6DocQ8P2rQoJVd8dnWCbG7PbqbUJ3grMpITWFn0WKsQRcVPtD13uhzzw=
X-Gm-Gg: AZFdTZeKHrae6Y7E0am29nvrnaFvteYeLxZCSI/p6Hdoseq083T0JBxJkrSbvf4MYAa
	8be7nSOMi95zG+EMmQzzq0tZjZ0vy113qi+67b5eH0uprf6NNwofZFXcQln0UXrt+6VrcVx4XQF
	9ZQjVtV86skBiiiVaL5YBU7iIRMXyJRaRcG5g2654olxFaFwShp3gysIUTNEenj2z/HusKloBnp
	yo2u55UiwR5zzHg2lDZ6uVgXS7JSUXMwmPgo8FE1JoUnsRghGlEpwkGTVvMnFzgH4x1aGS3yIbb
	jSdJJdV8uLXO16NeihgxErkz4ZuJmKq7a3ugug5MczGVcKG/CvyDMasFww+MhO6HyI5L2XXgFGQ
	amoSQ/Jjfegs5OHuM14e1ao0k46ZfYgFAqdrTkMuZTOMXE/sV1IcTg3uDwxirWgdVwOAGPuqdhr
	WioSVbcZZjA1OIZIqP
X-Received: by 2002:a17:90b:384b:b0:3b9:b9e2:2c84 with SMTP id 98e67ed59e1d1-3bbbb452ce1mr1971745a91.18.1797949488721;
        Tue, 22 Dec 2026 06:24:48 -0800 (PST)
X-Received: by 2002:a17:90b:384b:b0:3b9:b9e2:2c84 with SMTP id 98e67ed59e1d1-3bbbb452ce1mr1971722a91.18.1797949487943;
        Tue, 22 Dec 2026 06:24:47 -0800 (PST)
Received: from hu-faisalh-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6fb3441asm13124863a91.5.2026.12.22.06.24.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 06:24:47 -0800 (PST)
From: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
To: Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org,
        faisal.hassan@oss.qualcomm.com
Subject: [PATCH v4 2/2] usb: dwc3: gadget: linearize SG requests that exceed the TRB cache
Date: Tue, 22 Dec 2026 19:54:38 +0530
Message-Id: <20261222142438.3231920-3-faisal.hassan@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261222142438.3231920-1-faisal.hassan@oss.qualcomm.com>
References: <20261124111321.2731905-1-faisal.hassan@oss.qualcomm.com>
 <20261222142438.3231920-1-faisal.hassan@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: LtfkUl9FYKh7Q0N5cqbzW_MlEY4gOns3
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA0MSBTYWx0ZWRfXyONhQQvtARaU
 uRDNiMbXO2sOIaFDMMWSJaWnhcdOMT5UEQdIE7xdpmbSRiyTq3R2gGsyZTfbyv8ETNEN5JbXNlS
 EYUY3rhJziIm9Zh3PsPlrtWa5i1JZC8=
X-Proofpoint-GUID: LtfkUl9FYKh7Q0N5cqbzW_MlEY4gOns3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA0MSBTYWx0ZWRfX+COpwOLyXv5s
 OB8juFr4X+7tzcpKuHPJcrzaWJhu05kmHW/AjLsHA7hnG1TYX+B3aj3ipB4BgoTCu2mhIjNgs2x
 Ai+1OnLL0GTv1C7mF/Orwo/iE7ZcgCZPT4ljBTFdJdZoE9tLX7DNACu4iq+/u0ncnR9vqDA2jB3
 0veQZ47gcB6qOFcDIj5NqlJvDd00prFM7SSkfnobvxOPrXhVqAgmaB0vLjCY6dh7VgIRPsY+cWT
 bSGaF1zi7UUZ6AK+XwdFpbPHH1l8niouC1uvwhiCYkmwXPSTdmbA/sgfTUZkgd3zIu//WmJMhPb
 vZybaOtU5rq4abZ5SY5nVwRNbxBEpfcRP4GzGDUePrBUkd/Sh0VvQWKwfjzQLJJRYWWPjlqxAN9
 Hz96Qt3KDkseL33SZZ7+L8TTvzD5pV/s624dUNpg/J5lsR0t3/CZ855/6nD+r33RdNIGRTPfxLG
 nBi108KQLy7vIhNmp/g==
X-Authority-Analysis: v=2.4 cv=CLu/zhrD c=1 sm=1 tr=0 ts=6b2a8831 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=r0VfYQjOtzJjFwKkR1sA:9 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 malwarescore=0 suspectscore=0 spamscore=0
 phishscore=0 adultscore=0 clxscore=1015 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220041

The controller prefetches the TRBs of a transfer into an internal cache
that holds a fixed number of TRBs, determined by the core configuration or
15, whichever is smaller. The DWC_usb3 3.30a and DWC_usb31 2.10a
Programming Guides (section 4.2.3.3) and the DWC_usbx_ctl (DWC_usb32) 1.32a
User Guide (section 8.2.3.3) require that the number of chained TRBs needed
to construct a single packet never exceeds the configured cache size minus
one, where the -1 accounts for a Link TRB when a transfer wraps the TRB
ring.

The configured cache size is reported in GHWPARAMS4[5:0], so the usable
budget is min(GHWPARAMS4[5:0], 15) - 1 data TRBs per packet. The guides
state this rule for IN endpoints only.

Each scatter-gather entry of a request is queued as one TRB, so a gadget
function driver that hands down an IN request whose entries are smaller
than MaxPacketSize can exceed that budget with no way of knowing it. On
a SuperSpeed bulk IN endpoint, a 1024-byte request scattered across 16
pages of 64 bytes needs 16 chained TRBs for its single packet, more than
the budget allows: the controller never assembles the packet, the
endpoint keeps responding NRDY and the request never completes. The same
request runs fine at High-Speed, where the 512-byte MaxPacketSize splits
it into two packets of 8 TRBs each.

Walk the scatter-gather list of IN requests when they are queued,
counting the TRBs each packet would be built from, and copy the request
into a single contiguous buffer when a packet would exceed the budget.
Doing it at queue time lets a failed allocation or a scatter-gather list
shorter than the request length be returned to the function driver from
usb_ep_queue(), instead of leaving a request on the pending list that can
never be started. The original usb_request fields are restored on
completion, so function drivers stay independent of the controller
limitation. A request whose scatter-gather list was already mapped by the
function driver (sg_was_mapped) cannot be bounced and is left as is.

The host side already applies the equivalent workaround unconditionally
for every dwc3 instance through XHCI_SG_TRB_CACHE_SIZE_QUIRK. A request
that trips this check cannot be transferred at all, so applying the
workaround unconditionally can only turn a stalled endpoint into one
extra copy. That copy is a GFP_ATOMIC allocation of the request length,
which reaches order-4 for a 64 KiB request, but it is only reached by
requests that would otherwise never complete.

Fixes: eeb720fb21d6 ("usb: dwc3: gadget: add support for SG lists")
Cc: stable@vger.kernel.org
Signed-off-by: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
---
 drivers/usb/dwc3/core.h   |  10 +++
 drivers/usb/dwc3/gadget.c | 132 ++++++++++++++++++++++++++++++++++++++
 2 files changed, 142 insertions(+)

diff --git a/drivers/usb/dwc3/core.h b/drivers/usb/dwc3/core.h
index 294d2736cd28..f3fcc5c4d04d 100644
--- a/drivers/usb/dwc3/core.h
+++ b/drivers/usb/dwc3/core.h
@@ -389,6 +389,7 @@
 #define DWC3_GHWPARAMS3_FSPHY_IFC_ENA		1
 
 /* Global HWPARAMS4 Register */
+#define DWC3_GHWPARAMS4_CACHE_TRBS_PER_TRANSFER(n)	((n) & GENMASK(5, 0))
 #define DWC3_GHWPARAMS4_HIBER_SCRATCHBUFS(n)	(((n) & (0x0f << 13)) >> 13)
 #define DWC3_MAX_HIBER_SCRATCHBUFS		15
 
@@ -717,6 +718,7 @@ struct dwc3_event_buffer {
 #define DWC3_EP_DIRECTION_RX	false
 
 #define DWC3_TRB_NUM		256
+#define DWC3_TRB_CACHE_MAX	15
 
 /**
  * struct dwc3_ep - device side endpoint representation
@@ -961,6 +963,10 @@ struct dwc3_hwparams {
  * @trb: pointer to struct dwc3_trb
  * @trb_dma: DMA address of @trb
  * @num_trbs: number of TRBs used by this request
+ * @sg_trb_cache_sg: scatter-gather list replaced by a linear bounce buffer in
+ *			request.buf, NULL when the request is not linearized
+ * @sg_trb_cache_num_sgs: number of entries in @sg_trb_cache_sg
+ * @sg_trb_cache_orig_buf: request buffer replaced by the bounce buffer
  * @direction: IN or OUT direction flag
  * @mapped: true when request has been dma-mapped
  */
@@ -988,6 +994,10 @@ struct dwc3_request {
 
 	unsigned int		num_trbs;
 
+	struct scatterlist	*sg_trb_cache_sg;
+	unsigned int		sg_trb_cache_num_sgs;
+	void			*sg_trb_cache_orig_buf;
+
 	unsigned int		direction:1;
 	unsigned int		mapped:1;
 };
diff --git a/drivers/usb/dwc3/gadget.c b/drivers/usb/dwc3/gadget.c
index 623a6b0e316a..5c127f0b5fcf 100644
--- a/drivers/usb/dwc3/gadget.c
+++ b/drivers/usb/dwc3/gadget.c
@@ -191,6 +191,18 @@ static void dwc3_ep_inc_deq(struct dwc3_ep *dep)
 	dwc3_ep_inc_trb(&dep->trb_dequeue);
 }
 
+static void dwc3_gadget_restore_sg_trb_cache_buf(struct dwc3_request *req)
+{
+	if (!req->sg_trb_cache_sg)
+		return;
+
+	kfree(req->request.buf);
+	req->request.buf = req->sg_trb_cache_orig_buf;
+	req->request.sg = req->sg_trb_cache_sg;
+	req->request.num_sgs = req->sg_trb_cache_num_sgs;
+	req->sg_trb_cache_sg = NULL;
+}
+
 static void dwc3_gadget_del_and_unmap_request(struct dwc3_ep *dep,
 		struct dwc3_request *req, int status)
 {
@@ -207,6 +219,8 @@ static void dwc3_gadget_del_and_unmap_request(struct dwc3_ep *dep,
 					req->direction);
 	req->mapped = false;
 
+	dwc3_gadget_restore_sg_trb_cache_buf(req);
+
 	req->trb = NULL;
 	trace_dwc3_gadget_giveback(req);
 
@@ -1503,6 +1517,119 @@ static int dwc3_prepare_last_sg(struct dwc3_ep *dep,
 	return num_trbs;
 }
 
+/*
+ * Each scatter-gather entry is queued as one TRB, so an IN request backed by
+ * entries smaller than MaxPacketSize can need more chained TRBs to construct a
+ * single packet than the controller is able to cache. Section 4.2.3.3 of the
+ * DWC_usb3 and DWC_usb31 Programming Guides and section 8.2.3.3 of the
+ * DWC_usbx_ctl User Guide limit the chained TRBs a single packet may be built
+ * from to (CACHE_TRBS_PER_TRANSFER - 1), where the -1 accounts for the single
+ * Link TRB the controller walks as part of the chain when a transfer wraps the
+ * TRB ring. The cache itself never holds more than DWC3_TRB_CACHE_MAX TRBs, so
+ * clamp the cache size for cores built with a larger parameter before
+ * reserving the Link TRB. The guides state the rule for IN endpoints only.
+ *
+ * Requests whose scatter-gather list was mapped by the function driver cannot
+ * be bounced here and are left alone.
+ *
+ * Walk the scatter-gather list up to the request length, as the TRBs are built
+ * no further, counting the TRBs each packet would be built from, and report
+ * the requests that exceed that budget.
+ */
+static bool dwc3_gadget_sg_exceeds_trb_cache(struct dwc3_ep *dep,
+					     struct dwc3_request *req)
+{
+	struct dwc3 *dwc = dep->dwc;
+	struct scatterlist *sg;
+	unsigned int cache_depth;
+	unsigned int max_trbs;
+	unsigned int maxp;
+	unsigned int remaining = req->request.length;
+	unsigned int fill = 0;
+	unsigned int trbs = 0;
+	int i;
+
+	if (!req->direction || !req->request.num_sgs)
+		return false;
+
+	if (req->request.sg_was_mapped || req->request.length == 0)
+		return false;
+
+	cache_depth = DWC3_GHWPARAMS4_CACHE_TRBS_PER_TRANSFER(dwc->hwparams.hwparams4);
+	if (cache_depth < 2)
+		return false;
+
+	max_trbs = min_t(unsigned int, cache_depth, DWC3_TRB_CACHE_MAX) - 1;
+
+	/*
+	 * A list no longer than the budget cannot exceed it, whatever the
+	 * individual entry sizes are.
+	 */
+	if (req->request.num_sgs <= max_trbs)
+		return false;
+
+	maxp = usb_endpoint_maxp(dep->endpoint.desc);
+
+	for_each_sg(req->request.sg, sg, req->request.num_sgs, i) {
+		unsigned int len = min_t(unsigned int, sg->length, remaining);
+
+		remaining -= len;
+		trbs++;
+
+		while (fill + len >= maxp) {
+			len -= maxp - fill;
+			if (trbs > max_trbs)
+				return true;
+
+			fill = 0;
+			trbs = len ? 1 : 0;
+		}
+
+		fill += len;
+
+		if (!remaining)
+			break;
+	}
+
+	/* The transfer may end with a short packet. */
+	return fill && trbs > max_trbs;
+}
+
+static int dwc3_gadget_linearize_sg_request(struct dwc3_ep *dep,
+		struct dwc3_request *req)
+{
+	void *buf;
+	size_t copied;
+
+	if (!dwc3_gadget_sg_exceeds_trb_cache(dep, req))
+		return 0;
+
+	buf = kmalloc(req->request.length, GFP_ATOMIC | __GFP_NOWARN);
+	if (!buf)
+		return -ENOMEM;
+
+	copied = sg_pcopy_to_buffer(req->request.sg, req->request.num_sgs,
+			buf, req->request.length, 0);
+	if (copied != req->request.length) {
+		kfree(buf);
+		return -EINVAL;
+	}
+
+	dev_dbg(dep->dwc->dev,
+		"%s: linearize SG request len=%u num_sgs=%u exceeding TRB cache\n",
+		dep->name, req->request.length, req->request.num_sgs);
+
+	req->sg_trb_cache_sg = req->request.sg;
+	req->sg_trb_cache_num_sgs = req->request.num_sgs;
+	req->sg_trb_cache_orig_buf = req->request.buf;
+
+	req->request.buf = buf;
+	req->request.sg = NULL;
+	req->request.num_sgs = 0;
+
+	return 0;
+}
+
 static int dwc3_prepare_trbs_sg(struct dwc3_ep *dep,
 		struct dwc3_request *req)
 {
@@ -2023,6 +2150,7 @@ static int __dwc3_gadget_start_isoc(struct dwc3_ep *dep)
 static int __dwc3_gadget_ep_queue(struct dwc3_ep *dep, struct dwc3_request *req)
 {
 	struct dwc3		*dwc = dep->dwc;
+	int			ret;
 
 	if (!(dep->flags & DWC3_EP_ENABLED) || !dep->endpoint.desc ||
 	    !dwc->pullups_connected || !dwc->connected) {
@@ -2040,6 +2168,10 @@ static int __dwc3_gadget_ep_queue(struct dwc3_ep *dep, struct dwc3_request *req)
 				dep->name, &req->request))
 		return -EINVAL;
 
+	ret = dwc3_gadget_linearize_sg_request(dep, req);
+	if (ret)
+		return ret;
+
 	pm_runtime_get(dwc->dev);
 
 	req->request.actual	= 0;
-- 
2.34.1

