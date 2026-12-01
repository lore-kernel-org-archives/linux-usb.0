Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796162949;
	b=b6yZRSoxmX22k8hFmkw5uVXICGJx37D6UkpuZL0W+p34IUABUBmWcp7QmnkfsOkg2hQd
	 8NyfJsUc3mMeLut++/Paj/DrwNCwvRfin7KI5y6cz6J3gEpZmzv7yH8EZ8SqC+/qgAcUF
	 XNiHjUmilP222MvW6GSkK5hWDMevnxtkPS5zelDwAJMjt70CLfoUmDfwEtDG1vkzqG6qu
	 aEimVmAckDLju+JTPUj7gwOoAN8Bkdmu0KsDIivnMv1CFSkcUMmDt44+bu6VjgM8g5Ys0
	 kXg3gp1QeOQRc5h1qycn61Wj2Oa+27BrG51Tq/vaNyimrfiiBEGmV1nxqIueri1D7fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796162949;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=8HyAs0tiuGKC01/xGIbwZEkzea6ZWP+yF85KyADyMj8=;
	b=ibwqjL1yt0PzgRT8aHvmzD84pXtYeyD2QtK/jnvZEBSCD4G+czbH8n2Tn+kUKw7XjUdQ
	 +clcA1LWJ0eWYKfjDUuul5aDBNeQ81uPkDGVD/lj2N1Yrl1C7gatIeLZTOu+klvE0qpNX
	 oWS3lOJep0hNV7E4+Iu9gA/pUoZkIGaOnxb/CcwfC6FncByGegbxp/VPeDfWZFMAlS4mq
	 gdz5TX1w2+x1oUo2lJ8iRZtHHGprW62901oeW6ynNo67XI/9soxcoFreYplUrpZQCLJY4
	 zAUlHR13bTw6gFMZgd+mdEPzuQ87HCCAHkdKh66V8j9qA3hR6+W4jryAfAlm6P5GXMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FiSXySX0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CbNiQlJb;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AD73606A692
	for <linux-usb@vger.kernel.org>; Tue,  1 Dec 2026 22:09:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AD73606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FiSXySX0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CbNiQlJb
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1J17pW2886062
	for <linux-usb@vger.kernel.org>; Tue, 1 Dec 2026 22:09:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	8HyAs0tiuGKC01/xGIbwZEkzea6ZWP+yF85KyADyMj8=; b=FiSXySX0cnc68B0B
	1KnYtH9AUHDZS+jm2DfXiydHM1wx7MMIFAEnPlMuSx/Gz7vie/UcgM0eFBiPiFPi
	ZW3jmoUnyySso+sPgfPzFNDWQI0y3W0swQcjhLFtrJaYu1ZJxtdGO0VopGC2o2Sy
	ttXszxuofPGJcBuuycPziTCrVHddISbqeLl5aeqvDIUB629WP3uJkW8xxvGuUbx0
	x0BuXCeKlFUoQXl4Ct7rObWsEreDy6UiBY85uJ1KyY4L5OHKtyfSHjDg+x2T9LEC
	Ueo5Ql2cq5L+H4J9cEeg1UBpwdWJDZfRHzjQV0/I0TYlOvP/znjvLLSBxnbEu9Sf
	OL/ndQ==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja3ax0tns-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Tue, 01 Dec 2026 22:09:07 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-384c78aa0dbso15039637eec.0
        for <linux-usb@vger.kernel.org>; Tue, 01 Dec 2026 14:09:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796162947; x=1796767747; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8HyAs0tiuGKC01/xGIbwZEkzea6ZWP+yF85KyADyMj8=;
        b=CbNiQlJbS+I9fnZXvAN+Jw0pmREol2phXPWrOSICdaBHtblUbs57Wd/AgM0u0FuqZX
         J6uCjRQLkx7NyPHuRw5ut8rXIpAPJFTfFXUV9DDu55i90d59TddmchzDdM58dLFd8ugL
         mJvrrj70LuxqPJta9XN0/ofScHxM/Sg1+vi2DmdzFvEtN2u6IzgJ9BQYxp03x5hdN8u/
         JwqtItovgH/hreVvpIIDeG8LTpe+l6MB0bOdbC8OocN90Fjr05NYrclJ2LJwaxNsbAnG
         JsTldQKezGT35jPjEh5+UxegLJPl+vqTHuxxtfkYI5ClFCq6gSyBShLxRZQBAv1cZlda
         WLbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796162947; x=1796767747;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8HyAs0tiuGKC01/xGIbwZEkzea6ZWP+yF85KyADyMj8=;
        b=oHHYe7pQd7rVjxEwhXVrv5JVIqzs/66We5WipJQd3qyTZB1K7v6qMgIiCTUYyT8ngs
         XIX/Iy9HRESBmurv3TtWGdRtVSKncKuQhD+E3SMgzPTi5H5aNBSKS4kBM1EpZ/0vVYS3
         Yj0zKIp5aec3WaHhLCI/C14+hBYWBOBpzX9T8M9Nft3l8OO2JxsAn5HwnKXGU3Zig7uK
         AI9u3zCx+HGOrR9cAmQoSPQ3f/GjZy6ferUh4r0KhJTwrLdx8Bi3cjG1PsDLm6BHpGIU
         7GR+YZQuJK6XqhfxM04EKukdO5SoVG4Luk2dkvaLAg5Ke263c2sfy6bLWOcVnW+8993E
         8tQA==
X-Gm-Message-State: APuU4Z+33sa9jWKbntbWrpUbkbXFNrsYTRGj2kQW1wq5GRDqaiZt4z5L
	Mmw4+oGhh0EyP3oPOkcO2C3mUlRv1EmNvCcRrIioc/SLCxCIm74LMj4e61Cf3a+q5lIktmLxNEX
	QJwEoH2fk5/CZW9AdOECYtByDnwGy1TYiglT3KEcDOEFQgoJGI9adbHmHqzMA8eo=
X-Gm-Gg: AZFdTZdDXZlr+gqGaVEfJud7TkdESIqvOthnkpVlC13XPz+wOiYZglWgSloDhvmTUjd
	DNdQE5sIW8j+zEOGgWCq6ZvBRKPlQTXn+8khIm/JetWmmn65hURvYozrYXp0RaWcneTkyfuR40r
	PpL8W8AeBhG4ZuCtLWNO21VSG1mh/BET1CoutBRVFl7+iKRvGio6XQobYSKHXmFUeXqdlhhpIgx
	eXL0w4R/oNlrM2/ASATuIyYGqwlGYBARqvIiw//Ax/rhmZozgB96aDlFZcpGZls2Lu9uYVCpZgJ
	LqjXciTwxA/YYwnZEFGAOBUwB5lQwnYHQh4KvY3ncGiQS0CaQf/SH576XC+P8jehe820o4hz2M7
	f5BE47JdrF6tRmGZu4h3eo4tDgFc2wJSAEQVa1cWPKz3L+SfTFRvVwoJT2xLH6uvncMsGrxjzqK
	GRw3CeDDhqEjYrqYLp32ZjpxBh
X-Received: by 2002:a05:7301:6184:20b0:386:b006:c8 with SMTP id 5a478bee46e88-386b0060806mr28371917eec.35.1796162947044;
        Tue, 01 Dec 2026 14:09:07 -0800 (PST)
X-Received: by 2002:a05:7301:6184:20b0:386:b006:c8 with SMTP id 5a478bee46e88-386b0060806mr28371885eec.35.1796162946533;
        Tue, 01 Dec 2026 14:09:06 -0800 (PST)
Received: from hu-wcheng-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386f6651e2asm38279881eec.27.2026.12.01.14.09.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 14:09:06 -0800 (PST)
From: Wesley Cheng <wesley.cheng@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 14:09:03 -0800
Subject: [PATCH v7 4/4] ALSA: usb-audio: qcom: fix xfer ring IOMMU unmap on
 16K+ page kernels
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
Message-Id: <20261201-16k_offload_v1_b4-v7-4-ad9ddad2530d@oss.qualcomm.com>
References: <20261201-16k_offload_v1_b4-v7-0-ad9ddad2530d@oss.qualcomm.com>
In-Reply-To: <20261201-16k_offload_v1_b4-v7-0-ad9ddad2530d@oss.qualcomm.com>
To: Mathias Nyman <mathias.nyman@intel.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
        Michal Pecio <michal.pecio@gmail.com>
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-sound@vger.kernel.org,
        Wesley Cheng <wesley.cheng@oss.qualcomm.com>
X-Mailer: b4 0.13.0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA4OCBTYWx0ZWRfX1LSabfoNeyAL
 og+WlZs2p3x1r9g7zB1rcOwcGICqavF+DC2/Qqr1uHOHY6ulb5arkHbvASvCpGdVMt27N5MzroF
 7qMgn830J4xE8lFSHv4lFdribZu/xSg=
X-Authority-Analysis: v=2.4 cv=J5s/fwnS c=1 sm=1 tr=0 ts=6b0f4583 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=2sccOLmyyyIGCYaHHw4A:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-GUID: 7JjilLWF64oxRaStvJC4WFFxaDfjucMW
X-Proofpoint-ORIG-GUID: 7JjilLWF64oxRaStvJC4WFFxaDfjucMW
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA4OCBTYWx0ZWRfX4R4OSNXQCAqm
 t01oyfS9jq0Or9Ve8RwsIqy7bDOuF4V5y9kx6bPcQwIFtljjE/LF5pz/eUt5t5a7aiRrEzTbq9C
 CH14nud8sxZol44v2DXA1nUNsKaBU09eQopWykzMH1bnILVPEwGO71en7C84cVa7IBeqHYqK7f9
 UrmgfpveHv6cTnQvD3qDMwnLzmqaYZpcReHz6zDPQhliV/KEMpk9FFJkfraxs0Pd4xCKtjm2xfi
 E/cYs78y3t4N3T70fGOenloeuKSCe4VJ/OHuOV/ogbu27wsFKaiQMB8nqQaaNA2Qx7qTbtqjRgu
 voDZ5suMNIA05sLL0w+0pRIm6JIyAt0KQf8I3kdtcdiDuyBrz8YATeutnd/MCPBJS2EXZm/JU0l
 6MOm6PvG+F9vO488JyMnxzKY6sYVIjsC673bBkrUpWXAGdzChXCFBrgyPd6O3Oo+D1vgD8nD/1E
 DeVZP4OLOZZ6k8eqIgg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 phishscore=0 spamscore=0 clxscore=1015 bulkscore=0
 malwarescore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010088

TRB_SEGMENT_SIZE is hardcoded to 4096 bytes, but on kernels built with
a larger PAGE_SIZE (e.g. 16K or 64K page arches) the IOMMU still maps
and unmaps in units of PAGE_SIZE. The driver maps the page containing
the ring segment, but reports the start of that page as the ring
address and PAGE_SIZE as its size. This is only correct if the segment
starts at offset 0 in its page.

For both the transfer rings and the event ring, add that offset to the
mapped iova before sending it to the ADSP over QMI, so the reported
address points at the start of the segment rather than the start of
its page. Also report the sg entry length (TRB_SEGMENT_SIZE) instead of
PAGE_SIZE as the ring size. The offset is taken from the sg entry
rather than from the ring's DMA address, because when xHCI is behind an
IOMMU that address is an IOVA, and its low bits need not match the
offset within the page.

With the offset added, IOVA_MASK() on the reported iova no longer gives
the page-aligned iova that was mapped. Have uaudio_endpoint_setup() pass
back the mapped iova, and use it for the cached data/sync_xfer_ring_va
and the drop_sync_ep/drop_data_ep unmaps.

Fixes: 326bbc348298 ("ALSA: usb-audio: qcom: Introduce QC USB SND offloading support")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Wesley Cheng <wesley.cheng@oss.qualcomm.com>
---
 sound/usb/qcom/qc_audio_offload.c | 45 +++++++++++++++++++++++++--------------
 1 file changed, 29 insertions(+), 16 deletions(-)

diff --git a/sound/usb/qcom/qc_audio_offload.c b/sound/usb/qcom/qc_audio_offload.c
index 7e8bafd124b0..d3d32d9f8963 100644
--- a/sound/usb/qcom/qc_audio_offload.c
+++ b/sound/usb/qcom/qc_audio_offload.c
@@ -1177,6 +1177,7 @@ static int uaudio_transfer_buffer_setup(struct snd_usb_substream *subs,
  * @card_num: uadev index
  * @mem_info: QMI response info
  * @ep_desc: QMI ep desc response field
+ * @ring_iova: returns the iova the transfer ring page is mapped at
  *
  * Initialize the USB endpoint being used for a particular USB
  * stream.  Will request XHCI sec intr to reserve the EP for
@@ -1188,7 +1189,8 @@ static phys_addr_t
 uaudio_endpoint_setup(struct snd_usb_substream *subs,
 		      struct snd_usb_endpoint *endpoint, int card_num,
 		      struct mem_info_v01 *mem_info,
-		      struct usb_endpoint_descriptor_v01 *ep_desc)
+		      struct usb_endpoint_descriptor_v01 *ep_desc,
+		      unsigned long *ring_iova)
 {
 	struct usb_host_endpoint *ep;
 	phys_addr_t tr_pa = 0;
@@ -1196,6 +1198,8 @@ uaudio_endpoint_setup(struct snd_usb_substream *subs,
 	bool dma_coherent;
 	unsigned long iova;
 	struct page *pg;
+	unsigned int ring_size;
+	unsigned int ring_offset;
 	int ret = -ENODEV;
 
 	dma_coherent = dev_is_dma_coherent(subs->dev->bus->sysdev);
@@ -1220,6 +1224,8 @@ uaudio_endpoint_setup(struct snd_usb_substream *subs,
 	pg = sg_page(sgt->sgl);
 	tr_pa = page_to_phys(pg);
 	mem_info->dma = sg_dma_address(sgt->sgl);
+	ring_size = sgt->sgl->length;
+	ring_offset = sgt->sgl->offset;
 	sg_free_table(sgt);
 	kfree(sgt);
 
@@ -1231,8 +1237,11 @@ uaudio_endpoint_setup(struct snd_usb_substream *subs,
 		goto clear_pa;
 	}
 
-	mem_info->iova = PREPEND_SID_TO_IOVA(iova, uaudio_qdev->data->sid);
-	mem_info->size = PAGE_SIZE;
+	/* add intra-page offset so DSP IOVA resolves to the correct 4K slot */
+	mem_info->iova = PREPEND_SID_TO_IOVA(iova + ring_offset,
+					     uaudio_qdev->data->sid);
+	mem_info->size = ring_size;
+	*ring_iova = iova;
 
 	return 0;
 
@@ -1260,6 +1269,8 @@ static int uaudio_event_ring_setup(struct snd_usb_substream *subs,
 	bool dma_coherent;
 	unsigned long iova;
 	struct page *pg;
+	unsigned int ring_size;
+	unsigned int ring_offset;
 	int ret;
 
 	dma_coherent = dev_is_dma_coherent(subs->dev->bus->sysdev);
@@ -1288,6 +1299,8 @@ static int uaudio_event_ring_setup(struct snd_usb_substream *subs,
 	pg = sg_page(sgt->sgl);
 	er_pa = page_to_phys(pg);
 	mem_info->dma = sg_dma_address(sgt->sgl);
+	ring_size = sgt->sgl->length;
+	ring_offset = sgt->sgl->offset;
 	sg_free_table(sgt);
 	kfree(sgt);
 
@@ -1298,8 +1311,10 @@ static int uaudio_event_ring_setup(struct snd_usb_substream *subs,
 		goto clear_pa;
 	}
 
-	mem_info->iova = PREPEND_SID_TO_IOVA(iova, uaudio_qdev->data->sid);
-	mem_info->size = PAGE_SIZE;
+	/* add intra-page offset so DSP IOVA resolves to the correct 4K slot */
+	mem_info->iova = PREPEND_SID_TO_IOVA(iova + ring_offset,
+					     uaudio_qdev->data->sid);
+	mem_info->size = ring_size;
 
 	return 0;
 
@@ -1435,6 +1450,7 @@ static int prepare_qmi_response(struct snd_usb_substream *subs,
 				struct qmi_uaudio_stream_resp_msg_v01 *resp,
 				int info_idx)
 {
+	unsigned long data_ring_iova = 0, sync_ring_iova = 0;
 	struct q6usb_offload *data;
 	int pcm_dev_num;
 	int card_num;
@@ -1467,7 +1483,7 @@ static int prepare_qmi_response(struct snd_usb_substream *subs,
 	resp->std_as_opr_intf_desc_valid = 1;
 	ret = uaudio_endpoint_setup(subs, subs->data_endpoint, card_num,
 				    &resp->xhci_mem_info.tr_data,
-				    &resp->std_as_data_ep_desc);
+				    &resp->std_as_data_ep_desc, &data_ring_iova);
 	if (ret < 0)
 		return ret;
 
@@ -1476,7 +1492,7 @@ static int prepare_qmi_response(struct snd_usb_substream *subs,
 	if (subs->sync_endpoint) {
 		ret = uaudio_endpoint_setup(subs, subs->sync_endpoint, card_num,
 					    &resp->xhci_mem_info.tr_sync,
-					    &resp->std_as_sync_ep_desc);
+					    &resp->std_as_sync_ep_desc, &sync_ring_iova);
 		if (ret < 0)
 			goto drop_data_ep;
 
@@ -1537,11 +1553,9 @@ static int prepare_qmi_response(struct snd_usb_substream *subs,
 	uadev[card_num].usb_core_id = resp->controller_num;
 
 	/* cache intf specific info to use it for unmap and free xfer buf */
-	uadev[card_num].info[info_idx].data_xfer_ring_va =
-					IOVA_MASK(resp->xhci_mem_info.tr_data.iova);
+	uadev[card_num].info[info_idx].data_xfer_ring_va = data_ring_iova;
 	uadev[card_num].info[info_idx].data_xfer_ring_size = PAGE_SIZE;
-	uadev[card_num].info[info_idx].sync_xfer_ring_va =
-					IOVA_MASK(resp->xhci_mem_info.tr_sync.iova);
+	uadev[card_num].info[info_idx].sync_xfer_ring_va = sync_ring_iova;
 	uadev[card_num].info[info_idx].sync_xfer_ring_size = PAGE_SIZE;
 	uadev[card_num].info[info_idx].xfer_buf_iova =
 					IOVA_MASK(resp->xhci_mem_info.xfer_buff.iova);
@@ -1575,13 +1589,12 @@ static int prepare_qmi_response(struct snd_usb_substream *subs,
 	usb_offload_put(subs->dev);
 drop_sync_ep:
 	if (subs->sync_endpoint) {
-		uaudio_iommu_unmap(MEM_XFER_RING,
-				   IOVA_MASK(resp->xhci_mem_info.tr_sync.iova),
-				   PAGE_SIZE, PAGE_SIZE);
+		uaudio_iommu_unmap(MEM_XFER_RING, sync_ring_iova, PAGE_SIZE,
+				   PAGE_SIZE);
 	}
 drop_data_ep:
-	uaudio_iommu_unmap(MEM_XFER_RING, IOVA_MASK(resp->xhci_mem_info.tr_data.iova),
-			   PAGE_SIZE, PAGE_SIZE);
+	uaudio_iommu_unmap(MEM_XFER_RING, data_ring_iova, PAGE_SIZE,
+			   PAGE_SIZE);
 
 	return ret;
 }

-- 
2.43.0

