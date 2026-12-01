Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796146575;
	b=mQq6WgXSVlTQ6aTXD7a437tSfTEilakY9Zqzyw/dAKF8I/ppjrZBMIkFdYXXtt3htyrW
	 6ZVZNCX2Oztoonlin9QZ8qDSYrpl7SYpMxULoP90aqwVjO89wkNfQhyWs7/SKcAQ1GqK2
	 /qlo131QC6vt2KW8POGCDZfAiO2wMZbw7NQphqIeb3TbiwcK57sRVIefLo+GxZ3QjFTA0
	 ARk1lK5HPfaTa4jQxLW7e+BGA2iT6UR/ZjxF0bQKXziSS0qNY4x0L4iGOCZOpawhAD/cD
	 FaCvt8XS/FcWvVVm7bHcxrpI0HBIKwtUzWqJdlsyZKVxxuH1TSm9sPAi9l8FZ/C8Utg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796146575;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=TtUVm8IiIJE7CQNWKmOB0qvsNfpuHbfzL6NdHd8kWQ4=;
	b=phi//nmRa1xKV2HBPnXU4mKs0Brqnqd4fPNXA2dDUKs4Bw182exUgZFaQUV1GWlumAcv
	 P8Z5NHZOt8VoBAv9uBdE8Egphz5XKPiMfkhyxZHYjy0qhJZfXGGJC4eXRK40XZdkcT3Hm
	 udK/UheZlv3YGTPRelJEbNnyWQepIBhTUjvqkU3Oik1tYjm8+s5Wy9D7sPp2rR47vmIh7
	 8LUpRWsopD08eDGcZQD9JNd2DfEjpjgSBmhSyVbI/z0WDnT90s11PpoKRfYDXyX8kUMZa
	 HVjUHfdHLXBWadcZUxgmQe04kHNnASkLoBwMikGwzd2QMlLr4bPZpWhjru+3HV2jHFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=H9nbzy8c;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LYTKeWwJ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69052606A688
	for <linux-usb@vger.kernel.org>; Tue,  1 Dec 2026 17:36:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69052606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=H9nbzy8c;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LYTKeWwJ
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F6e132347293
	for <linux-usb@vger.kernel.org>; Tue, 1 Dec 2026 17:36:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=TtUVm8IiIJE
	7CQNWKmOB0qvsNfpuHbfzL6NdHd8kWQ4=; b=H9nbzy8cocdHFUqNei8p6oETdbc
	tsYFBKy1DyMSLHKh5VpdDyDTeroDDWNMZ8HLTBDzVrLOI8/aOPxzGGMuwOEr9rYo
	9KUkJhD16XWf6rpSAEaVJcBJna91FFXCwgGpAd5o/NJ8LcmxRrOKaj0nxVNMm6qN
	iFNnOXEhFG2EE6n9RtLkeyhoamVp07J9J6Mb1BrzpHemwKNuL5/hD31D/Wmmphgg
	FytzToBZOKIcNKLfMnXyuwNQCQvXbmcAoKWb2Iznm/jZX69w0fQB6xRHSapJqCzV
	js+H1G/P7W4EKvESb8S3FHsi9I235b7hr6r1ORrqsa9JkyEE47gETwrTPWw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9sadjrs8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Tue, 01 Dec 2026 17:36:13 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93f2373e9b4so1407567185a.1
        for <linux-usb@vger.kernel.org>; Tue, 01 Dec 2026 09:36:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796146572; x=1796751372; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TtUVm8IiIJE7CQNWKmOB0qvsNfpuHbfzL6NdHd8kWQ4=;
        b=LYTKeWwJ+UN9F3xcvPbW3HsDhY6Jsh2GznvQQQSD4l5+ZJj6Tc3oW/J+rL+TIi48K0
         /UOghKjYA46bIwIOB8mV0KPcuCjw+vAzo1DCxnK5Et48GiWUT/9Z0HTfJfTTF3NTKAu1
         NbltLo3Vnv4iko0ZXUT8EAX7lXtTeGE14tlQeLBmqf4kzR9wk7fwOM26nn5gJLDrmfl3
         FuVVC74rDcEaCwY1JtvlsWgKD1+3efaeoB0PLOhgpzVQW78/uGVw6BpTZMEEC1b2Q8RJ
         t0j4+uCIMjBzvhuGZ7BBBsLlch813mM+ffYRy+QDreX+qBbdutXUKRBKYWHk4yotWYl0
         rl5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796146572; x=1796751372;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TtUVm8IiIJE7CQNWKmOB0qvsNfpuHbfzL6NdHd8kWQ4=;
        b=rnteos0IijVVT2pAzAitM3JqfXuOHxZPyBKFe801ZKSIqrwAvEunPSBAM2yhIeQ27d
         gvu6U0lMm/hLDIm5LkBfsb8mUwapTqhyvTRe6LFowYcmRYw+IGUCOBCy9KlV8TueWOTI
         qWm/VMllDFy4Q6126eQsFLHBrWSV3waYI5LE/lR6aLY51XqrwUU+tJcOB/TVVqMx11YM
         M8oOku1//rivOHZrp+9khg2gne0uRdZlqQCiyQ+WVZub87SUzSPvzS/vmfypGeqzh1U3
         LEewPqvsr4fxGdWL2OkKyk/xdlKcyUB3L2A1gIL5lslvgsZara+3JQWY8k5zMnCC8Cd8
         6uIA==
X-Forwarded-Encrypted: i=1; AL+hErF32HRznNlN2MJfFv853BqJGCmsdXDhNJnPIxgCdUpZ6OW1cjXWE6QQ0dsToGEZBQIG0EFapkzJU2A=@vger.kernel.org
X-Gm-Message-State: APuU4Z9OF3Y9kdbxoiDioJaYS52GOAZLzv+sW2s6J7FyzlgaPVBy578h
	KvcOIF5/5+H6h6jI+8ProJpu7I9+WoyoLPMTFXkduAU4yG+alq+QrNPiG2akv/UQD6sPxmlqyGz
	J4TCkxTW59IRk8URMMJt/0SZc+HNY+ll2VnoUDcUrfU30oznBQbyZ5eXXK+J4QYY=
X-Gm-Gg: AZFdTZcZ1gghuksFcWo8MW51xg5Xj/8bhnvR/w9yxyCVTe52jHI/zw/SUBLoZsYbCyO
	UoOPa9ofT763HpTFtxnhCPfLQ24PdJ2lqdZh0eU5+Inu956kBjWJy9/09T4kyHTiUlHbUsgFaET
	fePpUEHYXu39wlPHit7NR0YtYYka2VVOmvS1R1YUVb4vkM72QN8DgP4tboCu7oVNFdZp/hTCsfm
	twlSvBt4+UCSUZcx/0LSBFPL+olIvQgLKbZOR0kWFFrIqylLdmSbO8kkTyCwUMVdlqfZiK5w2tJ
	HfKnwEnyvZCouOSQhQcYZ+RXeraK5DtplxyMdykX3tcl1P3IDQAUhuxuCm5e5UuNEOUBownTuS8
	TX2XJ/4CixJC4jxs60loMqs0t0kvKfOsavvqTaQLHIRis8cRomvFx5GHFtMX1NDVSnUgeBmewSr
	lxfF7N
X-Received: by 2002:a05:620a:29c5:b0:93f:2f37:2e5f with SMTP id af79cd13be357-949ba9e35b0mr6862592685a.30.1796146572307;
        Tue, 01 Dec 2026 09:36:12 -0800 (PST)
X-Received: by 2002:a05:620a:29c5:b0:93f:2f37:2e5f with SMTP id af79cd13be357-949ba9e35b0mr6862585085a.30.1796146571767;
        Tue, 01 Dec 2026 09:36:11 -0800 (PST)
Received: from QCOM-WFsSr66Fqw.qualcomm.com ([212.136.9.4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbb39dd4e7sm339386455e9.0.2026.12.01.09.36.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 09:36:11 -0800 (PST)
From: Igor Skalkin <igor.skalkin@oss.qualcomm.com>
To: "Michael S . Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: virtualization@lists.linux.dev, linux-usb@vger.kernel.org,
        linux-kernel@vger.kernel.org, Eugenio Perez <eperezma@redhat.com>,
        Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
        Vasilii Ianikeev <vasilii.ianikeev@oss.qualcomm.com>,
        Aiswarya Cyriac <aiswarya.cyriac@oss.qualcomm.com>,
        Anton Yakovlev <anton.yakovlev@oss.qualcomm.com>,
        Trilok Soni <trilok.soni@oss.qualcomm.com>,
        Matias Ezequiel Vara Larsen <mvaralar@redhat.com>,
        Igor Skalkin <igor.skalkin@oss.qualcomm.com>
Subject: [RFC PATCH v2 7/7] virtio-usb: support a guest UDC name prefix from the bind event
Date: Tue,  1 Dec 2026 18:35:36 +0100
Message-ID: <6a4a46f93c39f4e6de4d81d62e41521b478772a9.1796144390.git.igor.skalkin@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796144390.git.igor.skalkin@oss.qualcomm.com>
References: <20260924160907.145405-1-igor.skalkin@oss.qualcomm.com> <cover.1796144390.git.igor.skalkin@oss.qualcomm.com>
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
X-Proofpoint-GUID: LtIj2dwR4VOQSR-h8reB_kkbzcQO52_A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA3MCBTYWx0ZWRfX9Mq18lLvkrNP
 iqBSSl5RrKfI0lELgnkhMd57UV2FKdhN1y0k8pnCu7M0J0KcMLGNl9+dv6E9hfwFWH5WO97nGqv
 sDUnCd1fJxxY1K03NA9DdJvW675fI7Dw0pHjGIwv8Tcd0tXGsP5lQJ2s2zkPCduWde29jtN5XdX
 L1OInLOO5hFSMmv4kcqDq0X0xgB3ZNeu/q1prVqqkUr9i+R7IBfTBGVO0XDBglMa+mZDf0Mjl8O
 keeCVkcsyMOvvUDsk6CzF8rZpYu2qt9CGRb5wXW/ZHrSs0/qKJU1L8Ws7YJKNVa+wlMkYGd2kLj
 b7N5Gn56dvHlrCAUfP30vGu+u4T1TAhg1hbuPbc1fUsxQJcVMtfJlrRY6DwNP0b/OuhTqWghL/Q
 SfTYsW/DXGZm5Ptr9VXIdevvTTWcw8zfvyRmC6LJOjiR2D8txxifT+P+/l2eQLPBQxLineaOx45
 PUzJlfj3+eYtQF7EQig==
X-Proofpoint-ORIG-GUID: LtIj2dwR4VOQSR-h8reB_kkbzcQO52_A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA3MCBTYWx0ZWRfX7MSDOTvxNYPK
 eWSEupTigLa4Feagvc0b4WQl3mIPgJXMxAtaFmUEtXC63echpGqSjFjSqhOkYgMXwr2iGl9ejZJ
 CRMFJdSuTHYDMHmx1sn0FF3BC/ts7pI=
X-Authority-Analysis: v=2.4 cv=SpUFe/O0 c=1 sm=1 tr=0 ts=6b0f058d cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=dNlqnMcrdpbb+gQrTujlOQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=CuinUPPoDi4M3SHEpdwA:9 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 adultscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010070

Let the host backend supply a name prefix for a port's UDC parent
platform_device via the bind event, instead of always using the
generic GADGET_NAME. When present, the prefix is used verbatim as
the parent device's name and the gadget name becomes
"<prefix>_p<port>"; when empty, behavior is unchanged.

Signed-off-by: Igor Skalkin <igor.skalkin@oss.qualcomm.com>
---
 drivers/usb/virtio_usb/device.c | 47 +++++++++++++++++++++++++++------
 include/uapi/linux/virtio_usb.h |  4 ++-
 2 files changed, 42 insertions(+), 9 deletions(-)

diff --git a/drivers/usb/virtio_usb/device.c b/drivers/usb/virtio_usb/device.c
index 0d44cb1dce6e..d6fc1cc19713 100644
--- a/drivers/usb/virtio_usb/device.c
+++ b/drivers/usb/virtio_usb/device.c
@@ -1481,11 +1481,26 @@ static int virtio_usb_dc_get_endpoint_info(struct virtio_usb_dc *vudc)
 	return rc;
 }
 
-static int virtio_usb_dc_parent_create(struct virtio_usb_dc *vudc)
+static int virtio_usb_dc_parent_create(struct virtio_usb_dc *vudc,
+				       const unsigned char *udc_prefix)
 {
+	size_t prefix_len;
+	char *parent_name;
 	int rc;
 
-	vudc->pdev = platform_device_alloc(GADGET_NAME, vudc->port);
+	prefix_len = strnlen((const char *)udc_prefix,
+			     VIRTIO_USB_UDC_NAME_PREFIX_MAX);
+	if (prefix_len) {
+		parent_name = kasprintf(GFP_KERNEL, "%.*s", (int)prefix_len,
+					(const char *)udc_prefix);
+	} else {
+		parent_name = kstrdup(GADGET_NAME, GFP_KERNEL);
+	}
+	if (!parent_name)
+		return -ENOMEM;
+
+	vudc->pdev = platform_device_alloc(parent_name, vudc->port);
+	kfree(parent_name);
 	if (!vudc->pdev)
 		return -ENOMEM;
 
@@ -1568,6 +1583,7 @@ static void virtio_usb_dc_event_process(struct virtio_usb_event *event)
 	switch (le32_to_cpu(evt->code)) {
 	case VIRTIO_USB_EVT_DEV_BIND: {
 		u8 max_speed;
+		size_t udc_prefix_len;
 
 		if (vudc->registered) {
 			dev_err(&vusb->vdev->dev,
@@ -1594,7 +1610,8 @@ static void virtio_usb_dc_event_process(struct virtio_usb_event *event)
 			break;
 		}
 		if (!vudc->pdev) {
-			rc = virtio_usb_dc_parent_create(vudc);
+			rc = virtio_usb_dc_parent_create(
+				vudc, bind_evt->udc_name_prefix);
 			if (rc) {
 				dev_err(&vusb->vdev->dev,
 					"Failed to create UDC parent device\n");
@@ -1603,8 +1620,18 @@ static void virtio_usb_dc_event_process(struct virtio_usb_event *event)
 				break;
 			}
 		}
-		vudc->gadget.name =
-			kasprintf(GFP_KERNEL, "%s_%d", GADGET_NAME, port_id);
+		udc_prefix_len =
+			strnlen((const char *)bind_evt->udc_name_prefix,
+				VIRTIO_USB_UDC_NAME_PREFIX_MAX);
+		if (udc_prefix_len) {
+			vudc->gadget.name = kasprintf(
+				GFP_KERNEL, "%.*s_p%d", (int)udc_prefix_len,
+				(const char *)bind_evt->udc_name_prefix,
+				port_id);
+		} else {
+			vudc->gadget.name = kasprintf(GFP_KERNEL, "%s_%d",
+						      GADGET_NAME, port_id);
+		}
 		if (!vudc->gadget.name) {
 			rc = -ENOMEM;
 			kfree(vudc->veps);
@@ -1627,7 +1654,6 @@ static void virtio_usb_dc_event_process(struct virtio_usb_event *event)
 			break;
 		}
 
-		//vudc->gadget.dev.init_name = gadget_name;
 		vudc->gadget.dev.parent = &vudc->pdev->dev;
 		rc = usb_add_gadget_udc(&vudc->pdev->dev, &vudc->gadget);
 		if (rc) {
@@ -1770,11 +1796,16 @@ int virtio_usb_dc_event_populate(struct virtio_usb *vusb)
 {
 	struct virtio_usb_queue *evt_queue =
 		&vusb->vqueues[vusb->dev_vq_base + VIRTIO_USB_VQ_EVENT_IDX];
+	size_t evt_size;
 	struct virtio_usb_event *events;
 	int rc;
 
-	events = virtio_usb_events_alloc(vusb, evt_queue,
-					 sizeof(struct virtio_usb_dev_event));
+	evt_size = max_t(size_t, sizeof(struct virtio_usb_dev_event),
+			 sizeof(struct virtio_usb_dev_setup_event));
+	evt_size = max_t(size_t, evt_size,
+			 sizeof(struct virtio_usb_dev_bind_event));
+
+	events = virtio_usb_events_alloc(vusb, evt_queue, evt_size);
 
 	if (!events)
 		return -ENOMEM;
diff --git a/include/uapi/linux/virtio_usb.h b/include/uapi/linux/virtio_usb.h
index 238052b4f0a9..d3199cbd7d10 100644
--- a/include/uapi/linux/virtio_usb.h
+++ b/include/uapi/linux/virtio_usb.h
@@ -193,6 +193,8 @@ struct virtio_usb_dev_ep_info {
 #define VIRTIO_USB_EVT_DEV_RESUME 5
 #define VIRTIO_USB_EVT_DEV_UNBIND 6
 
+#define VIRTIO_USB_UDC_NAME_PREFIX_MAX 64
+
 struct virtio_usb_dev_event {
 	__le32 code; /* VIRTIO_USB_EVT_DEV_XXX */
 	__le16 port; /* Device ID */
@@ -204,7 +206,7 @@ struct virtio_usb_dev_bind_event {
 	__le32 code; /* VIRTIO_USB_EVT_DEV_BIND */
 	__le16 port; /* Device ID */
 	__u8 max_speed; /* enum usb_device_speed */
-	__u8 padding[9];
+	__u8 udc_name_prefix[VIRTIO_USB_UDC_NAME_PREFIX_MAX];
 };
 
 /* VIRTIO_USB_EVT_DEV_SETUP */
-- 
2.49.0

