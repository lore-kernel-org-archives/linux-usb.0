Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798395794;
	b=ic8U26cR+HR6mYkaGRevpFiO7ClLGTE5+KjHwydTUNhoQuKznmAm34Q3R4iKhOEDbrwp
	 UCb3sKukInl768mggMAdu6XQn5ZOVjji/j9Mf25ExGbAWyfEkInofH80QYmAyIjQKqMk/
	 EqChqmE+/oNyR1UxUEL92vAvVjf7577neKPePszCSZv62DK7sfK/Rjil43r2OOJsflvJx
	 4mSpIF948YWU8KMwKtg1jjAkmKPkuz2plbHlKoFo6d4E8DEai2Wf0IptvFZA8aq5p1A1n
	 XnQ2umlVW8vv0QxvvfFFrboSv7nme94w3cBTbIFjOt978dlD4t5fsNi5s/iqLjhldrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798395794;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=lyrH9U77hXhiYga6sJmhOPRB6bdBRciKY1rHZxI9Mxg=;
	b=e4teIkeGyq8iy7fMIrgoGraWWZrAl8W9kxPe2TZ5M+0b7CMiaYKACYfUZ26FAOv5DN1y
	 RDFuBM0Ml6EfchHxWsxI88qWcWmqvGQsmCxHq4SJQcZb+UceMaysdLm7e6g4UOb1Tp8gl
	 tAkygtczVpk3uFNdO9dauJFpbq/LNkVg12SSo8j6kb1N6Lj1yaznujHHmmv5UBJ3n4mG2
	 WrIfKcEFNVcqGXi8tuHdBl7QF2/SCGmY7yrfS4SQ93NRF8ZHKMj7zFgQPCicjFccXPx/E
	 KDQdTeqvwOfuUXIkrxR6rpTnxQxfQTcxGs8pa+3kKlp/1lFG5wCYEhOXZ50r97HzgaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=A6bGwXbY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Se6RuXgM;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AD7F606A326
	for <linux-usb@vger.kernel.org>; Sun, 27 Dec 2026 18:23:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AD7F606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=A6bGwXbY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Se6RuXgM
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BRBmle11200440
	for <linux-usb@vger.kernel.org>; Sun, 27 Dec 2026 18:23:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=lyrH9U77hXh
	iYga6sJmhOPRB6bdBRciKY1rHZxI9Mxg=; b=A6bGwXbYsVXzsMnLY4WN16GmIlF
	Hhq6mffhwYmPTDWaNO3veoXm5rVyDG4ywJ4+qedRHviSuRrv1u6CuOgz3TXJrq7P
	7MZK8ESeR2PWcX4iZtNr2fq0dZDxAP6JKhjzq9/i+WzzdG2J9YvYF919sf5u78C2
	9cr0gGDptfSnQB311dXvbvuhE2TdKeDAoTQDN3YLUCvbwquNR2kL1AQ20d48rlG7
	Xdrdz0uH8vT00dMDIB220117KVSqJELzCUQT5jNdx0hWbIAlCIgxSE9Hbftofx9g
	cd+njT3JSSZhzW+0FULmiJLFiuxajFhCdtmw3Qt5Dji8q1pVvunlFxlfPCQ==
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt4wh30jn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Sun, 27 Dec 2026 18:23:12 +0000 (GMT)
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1cd844d86daso88504c88.1
        for <linux-usb@vger.kernel.org>; Sun, 27 Dec 2026 10:23:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798395791; x=1799000591; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lyrH9U77hXhiYga6sJmhOPRB6bdBRciKY1rHZxI9Mxg=;
        b=Se6RuXgM91T9M99bMNnGzyizVGI/JXXg3tMSkv4iu+mnDyJXsRkneoHuJcj9I5BrUi
         itDOa2YmPvPANgpWb9oUtapncEh+6e3BfpErHTfhbnk67Tk86oAn8+TLcbBNT6gmocuc
         SqyY8L2l4MUHL8HQttiULz8ygrS9XP4l/I/nPFnEJ1GZt6G5zWXgMpxiyxFaebFAl9nI
         3Jm+Eq9BGSKqQGuiZ0+zDyPepwOLsDX1uVF5oq0QAQNmUdkhW1sW0cTC5KB5JWT53iMj
         OjJUFdww1hRW6CDVVvNZHiIz26FdrD7VMXZiq5PS3N3+vXCxOWAtZru68TwuFWy+3Ibo
         8ACA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798395791; x=1799000591;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lyrH9U77hXhiYga6sJmhOPRB6bdBRciKY1rHZxI9Mxg=;
        b=TAGMvIpSJCn3j1uxumEGM/rOcVF526QoMlj9Jo2u2bzF6/vmVqp52qLe9L71CY2cXZ
         5tkQUZclzFyjxYSZJ34WafaZrdeBMiU9E1wH3UbJvU2EYxVaVN/0Cpx0tq6vN33Oj3Iv
         p9s4wcvobUZ82gEfeNdk0KeH6LhyNhVY5+Puxp0HaC7Kb0HLP5869v77NCoixuoI6bwj
         6yBrdFxiN2f8ybqJ8la1u1t4Qkiu16/qspBIjH5UT5dsQN7ZySsrjtWavT5ht2MclGxX
         gWlrjD5JTyrU2a+XVfI46dd7GR9s1OVP3+jYtE58g+TzCXWcZvCKeumFnXCvHzArEsmq
         fOBw==
X-Gm-Message-State: AB4q+uG6sQX1wUJej6vVk3kkn9B6Q60h5XlgDC4PSq1ny1i6vYUffyVg
	pREwUN/UhdV2CdEOWdRqwgBnhOhpH2jX2Kq1qUVFrssTBcUlclKH4zCTCLOQGOkIhr7vpBFoo3g
	GPgTxlNfwb3VKsd9pU3BPyNgFQJz98F6/gUqR6DEm+pg3ifyK+zCdXoj7OiYRmts=
X-Gm-Gg: AZFdTZfl8nfJhtAqjGDeslX0k+fNgUsqlMYSnKmf/FseY6kBqx0fUtqK9JpwbzVIPa7
	SVxaCasGVuD4IwqgVRuga5s9dnCgybZqmIXUF0w5x/RY9EhEE21ylDnGJ5mkVfBFEIAKenJNxh5
	PO8nwDawNto4nlyIxoJv2S1L8Bhw75gJqQoS8XY6NRKhigS7lTIjoSmugq3rfp8ISinBQ91KnuJ
	Uu+2tVAaOd6ThydYQIKY1wVxsIncTk36+5xRvgOJVI0Uhm5xH5cTrvDKRHuYK37sTHJGv8n2MXw
	srrOuWkyns2DL+I6ZgTYH8xGnkDIsaxrF5evx191Csgxx3B6/jh/7S8p0yBdltwCp7zPfHWV/n8
	qWtPlIqiiLWOPqpAbl3q8szYGa3ePfPYBdeiyPN5OE2aePFYzdit7bgh/gx2Pr5EbLPmZMZf+Ko
	1K9KsKWfTFPbPVeQ9U
X-Received: by 2002:a05:701a:694c:20b0:1b7:7b48:31b6 with SMTP id a92af1059eb24-1c9ba356197mr16829664c88.31.1798395790989;
        Sun, 27 Dec 2026 10:23:10 -0800 (PST)
X-Received: by 2002:a05:701a:694c:20b0:1b7:7b48:31b6 with SMTP id a92af1059eb24-1c9ba356197mr16829646c88.31.1798395790488;
        Sun, 27 Dec 2026 10:23:10 -0800 (PST)
Received: from hu-faisalh-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb472absm84337086c88.8.2026.12.27.10.23.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 10:23:10 -0800 (PST)
From: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
To: Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org,
        faisal.hassan@oss.qualcomm.com
Subject: [PATCH v5 2/2] usb: dwc3: gadget: linearize SG requests that exceed the TRB cache
Date: Sun, 27 Dec 2026 23:53:00 +0530
Message-Id: <20261227182300.1387428-3-faisal.hassan@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261227182300.1387428-1-faisal.hassan@oss.qualcomm.com>
References: <20261222142438.3231920-1-faisal.hassan@oss.qualcomm.com>
 <20261227182300.1387428-1-faisal.hassan@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDA3MyBTYWx0ZWRfXxOaTb24GzWsP
 TZ7kgTiZe5rLZyrBLtN6A5huLeoGdfSQDUjJCLQ6OCTVmzgdFr1Br87NEYYUckZ4rzNB5gLv+4J
 uPY/2Q0EheWa0EZ2RWeMJ8NtGT2KTDBNhv5weB8wPDVcAuxNH9aWchhPWBaE2jtfo7JEzq320VO
 cgAhj38onMf/dhiW+G/TN3+lA7vcCEyg3OL1bz9y58BLtsG9GDbwblZx1xMFy0xYdPk3rt6V5Ft
 UQeMGVHieEuIVQMZYO7ICn8lwO5rSapGmEShC8bfInSu9QO/rjM6u7XFZzV/0lGR5Ipyz+TqnBc
 wQhcrFBrstWOH21mesfFKet95f/1wgKhNZWOzQlW/CU7hhg403/1aSwuSnbG1AKAmS/H+EnSnxa
 gGWSFg53PeCbAN05IRn8Q/g8Wx/6rBjEoyBo4QajbnmrvlT26KB6mo/6RfJtl756kZWpSgwaobA
 /u3mNGu8uasnN6g7Dtg==
X-Proofpoint-ORIG-GUID: GOLbMkLnDKtpjwCp5KseOdudIhBEkVi0
X-Authority-Analysis: v=2.4 cv=dJkzC+Zb c=1 sm=1 tr=0 ts=6b315790 cx=c_pps
 a=SvEPeNj+VMjHSW//kvnxuw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=r0VfYQjOtzJjFwKkR1sA:9 a=Kq8ClHjjuc5pcCNDwlU0:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDA3MyBTYWx0ZWRfX7/CMlptDaTZb
 LckhUiDGhU5otFK0ld7YbR5zkIb9bVPZVNxTJKZxgz4wQtZOdllB3TMe6BOYq7NgZif4yAQwiRd
 dTn0U7PSYmjRcwWuMJ+Hk+vGjg7BtdM=
X-Proofpoint-GUID: GOLbMkLnDKtpjwCp5KseOdudIhBEkVi0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-27_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 lowpriorityscore=0 clxscore=1015 spamscore=0 phishscore=0
 priorityscore=1501 malwarescore=0 impostorscore=0 suspectscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612270073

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
A request longer than the 24-bit TRB size field can describe cannot be
queued as a single TRB and is rejected with -EMSGSIZE.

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
 drivers/usb/dwc3/gadget.c | 139 ++++++++++++++++++++++++++++++++++++++
 2 files changed, 149 insertions(+)

diff --git a/drivers/usb/dwc3/core.h b/drivers/usb/dwc3/core.h
index d552d86d4e2e..406410e20904 100644
--- a/drivers/usb/dwc3/core.h
+++ b/drivers/usb/dwc3/core.h
@@ -387,6 +387,7 @@
 #define DWC3_GHWPARAMS3_FSPHY_IFC_ENA		1
 
 /* Global HWPARAMS4 Register */
+#define DWC3_GHWPARAMS4_CACHE_TRBS_PER_TRANSFER(n)	((n) & GENMASK(5, 0))
 #define DWC3_GHWPARAMS4_HIBER_SCRATCHBUFS(n)	(((n) & (0x0f << 13)) >> 13)
 #define DWC3_MAX_HIBER_SCRATCHBUFS		15
 
@@ -715,6 +716,7 @@ struct dwc3_event_buffer {
 #define DWC3_EP_DIRECTION_RX	false
 
 #define DWC3_TRB_NUM		256
+#define DWC3_TRB_CACHE_MAX	15
 
 /**
  * struct dwc3_ep - device side endpoint representation
@@ -959,6 +961,10 @@ struct dwc3_hwparams {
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
@@ -986,6 +992,10 @@ struct dwc3_request {
 
 	unsigned int		num_trbs;
 
+	struct scatterlist	*sg_trb_cache_sg;
+	unsigned int		sg_trb_cache_num_sgs;
+	void			*sg_trb_cache_orig_buf;
+
 	unsigned int		direction:1;
 	unsigned int		mapped:1;
 };
diff --git a/drivers/usb/dwc3/gadget.c b/drivers/usb/dwc3/gadget.c
index fd6786345ae9..a80065d33c10 100644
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
 
@@ -1503,6 +1517,126 @@ static int dwc3_prepare_last_sg(struct dwc3_ep *dep,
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
+		if (fill + len >= maxp) {
+			if (trbs > max_trbs)
+				return true;
+
+			len -= maxp - fill;
+
+			/* Whole packets within one entry take a single TRB each. */
+			len %= maxp;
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
+	/* The linear request is queued as a single TRB. */
+	if (req->request.length > DWC3_TRB_SIZE_MASK)
+		return -EMSGSIZE;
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
@@ -2023,6 +2157,7 @@ static int __dwc3_gadget_start_isoc(struct dwc3_ep *dep)
 static int __dwc3_gadget_ep_queue(struct dwc3_ep *dep, struct dwc3_request *req)
 {
 	struct dwc3		*dwc = dep->dwc;
+	int			ret;
 
 	if (!(dep->flags & DWC3_EP_ENABLED) || !dep->endpoint.desc ||
 	    !dwc->pullups_connected || !dwc->connected) {
@@ -2040,6 +2175,10 @@ static int __dwc3_gadget_ep_queue(struct dwc3_ep *dep, struct dwc3_request *req)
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

