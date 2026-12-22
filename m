Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797949488;
	b=cFgEnBUmpe7PryMqDrCwj6nnyBwvQLkizeaj77Y4jZGWNMTD8blyLKM05b9qdoEXrSt0
	 UiiP7KSm8zDknMcit8heVwECbvpjJjJOTAJSeabhXU+ic1RIsg56S+RWOKWs4ZcrloPM7
	 sLiwJaUnSTlMv4KMwoX4zU7D7iQBo8TjMRE+xN/Lqu5/33C6oc/kyN5qQm4jGEj9VxPJN
	 1sSDiJrDYKN7f7mVRdVBL31HhM92JGMJoMbkHSenBU6fVZdXdtyFklb1/50RtD8H22vHr
	 sPIrCytETxdw0z+giE0xEdSahkoDLG28p1rvb6ukRGWONrMbK5N2+pnYNQBOVcllShQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797949488;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=SHeX9QXGxQSPkLeTcMLnHqrZvF7zY/QlKz4wTR1zJBg=;
	b=YBZY+kujKtNQNM7AFJ2owCsrgqAI6DqLKje/lOwcwziz3H8ZIzFMrZrnDAdRfujhusLZ
	 IzHf8CA9hcyZJhIaHH7+Jm0xox9AR+/EGj5XKqNcAuCimAPKnVSTJkYBXtBqbsxWCat2g
	 gbg1h5eDh5diJtfbZoedvTEgSK72j4nxhE6wLmdIzKvSDt7UdWss7y4+bIncI4lW1pfoB
	 AKA0RMW/zWaFMh5hEyvR+1HWvLg9BZioqdkkgvCK1iy6qOGBqWCXqODj8B9jZn5TgUJi4
	 XLpF3RedOyeUYrTokTeObuwCE6Unl+Fh1ePNS2EqNtlYR4EiHNWIy9VfolBXSAq/bPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=L5hwpR6h;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WkWqNRKl;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FD66606A687
	for <linux-usb@vger.kernel.org>; Tue, 22 Dec 2026 14:24:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FD66606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=L5hwpR6h;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WkWqNRKl
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMELVn92718453
	for <linux-usb@vger.kernel.org>; Tue, 22 Dec 2026 14:24:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=SHeX9QXGxQS
	PkLeTcMLnHqrZvF7zY/QlKz4wTR1zJBg=; b=L5hwpR6hNNCd0hUodNsVu7ZSD4b
	7Iv9/BzoqanbRRFtJPZY94F52xArh5QFELGUZ0L3otodm72EWGcaLtfbrZbqm/dq
	D5iEmgBeGp/ADjlb9XXNm3Plb6vHRXkaoCLU1o2U/uu248DDhHRJ2HxgcEUbWwKt
	4oRElJ+Y/g4ukpA1q3zpxsMEPaxI4/KxlgrhjzD4+YVhU1+Ell/PIQj+0+VLXJRF
	1bH1f5OeCNUrpZ+weEEuoWXdMcsN+Aknh/2ZlK3G9TIEafjQJQuIE0t2R+IneqLZ
	A0lxgBBoRX8RM/j7w4wowK6QIDsjmABAZdCn/PdE+9OyfDXMSo+F2c+m2aw==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqbvau34f-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Tue, 22 Dec 2026 14:24:47 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8f24a1c6694so781823b3a.3
        for <linux-usb@vger.kernel.org>; Tue, 22 Dec 2026 06:24:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797949486; x=1798554286; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SHeX9QXGxQSPkLeTcMLnHqrZvF7zY/QlKz4wTR1zJBg=;
        b=WkWqNRKltKUXb5XsxJpbJV+gQtlDZ2ksLeR6x7N26REymO5w3UApZNdQ4F2+PQvDM3
         wecQKiKZM4KS5tmqDqOXTkvXnTCHcjUzslUeQSQY8oE/qK6IVq7u5fQKbymKR9MB9xbv
         Cujjk0oyJR2mgfVKCZdjmQ9T1lFhLeOJTfUgvA++ywXSgXzopMWIAA6A3nTOlDEvJQbS
         skW+irIbNDnJPc3e2pL1r14yNGbVwjeKdEC9sW6pm+21vdwLBG9CwrrOB2+zNZwFffTR
         LQP9V7d/DhALc+BTvz/tekDDUh28g2iR0OVrkjj16i3azgtU+7xUUHYFzNv1QCldEnUj
         AQNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797949486; x=1798554286;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SHeX9QXGxQSPkLeTcMLnHqrZvF7zY/QlKz4wTR1zJBg=;
        b=NvwQokHCPUUlrp75z/eGcXKtJ5uP+S1CfmJkMXskHs1GJhlX4xuU65OBBpJZng81Q3
         eU9yaeLsoBXLroBz/b94oVmPYDskoGxQ0T5ovtbXP0MWMtScOYtI90jgIlC3xUycfEuD
         nqJ+b+qzM96mVdONZn9mhbEpRZ3rNrmIoDkYD9w5nmJ4A/bDsbgf/nHZ+9Vgli++38F2
         OQsATMr032GKJ0KIpLQPaSpSGM6DOQqzUYKUs22rjHbknuqS7blP4g+mezTAPi4XNfpq
         gfS5lJkqm23aTKllwmZXkMPiG3939Z1vKWEgYSpQKHehsLAD7gyd/ZjivkchAYd3gEOe
         dTMw==
X-Gm-Message-State: AB4q+uF1r62GnPcGhNqkGpvWYTMdFslJ9J+Pqbos6Q0ktSIPEys3NLSO
	XQZsdXthIpz9M/au3hl9u4jH1ddBEsXZnnWLj6dC8voqoLSrnHJ2uvcwkEmxOkY8f723GvxmVpg
	GACl1rZw35Vd12vbFXhlrR+FlemPMYsB77y6o0V3eXbWg3PwniIZkFFLdxeSjP74=
X-Gm-Gg: AZFdTZdyBglwQktbHwk+V5TP2ukzaM0pZb3+S+aKUw8yl3D8ULXzFJTOnZ5vk6aohCc
	gv5QEXkgHOS7eNmeRyCcUVqIVhMU61fE6Vit5CRjv1KOqO+ZPiiKyXvaxFF7SvevUSoOwt+uqlz
	joc4dNvGEipmLY7txClJiv3TT4ohp3FCqchhoRtehMUAF1K0sR+L2458WW00YKFikm3iEEjWDwv
	LqCvme17r+m9Vh3VeXaZkiHEbjcwBs3W7WDx6lPI7cpUGw5AFsOGA8bqwRGxMKypAjmddvrnsim
	SB17rzeGJ6nNn47BxSpFVIT8++EeeIWzAD+2nkjNCCp0xgOE5SWgkrHrNmZmksoiij9TwfJeloN
	R10nLVudjXzE6RouNzyDIe1smgpg0XKSuRUR2X/W2oqaCdc/JBdN8m+8WlcuDPc0YuGhcckmjaK
	MOrzgwo/DtgVqVVzPX
X-Received: by 2002:a17:90b:39c5:b0:3b9:c8cf:7b36 with SMTP id 98e67ed59e1d1-3bbbb7b44a4mr2095302a91.39.1797949485989;
        Tue, 22 Dec 2026 06:24:45 -0800 (PST)
X-Received: by 2002:a17:90b:39c5:b0:3b9:c8cf:7b36 with SMTP id 98e67ed59e1d1-3bbbb7b44a4mr2095279a91.39.1797949485423;
        Tue, 22 Dec 2026 06:24:45 -0800 (PST)
Received: from hu-faisalh-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6fb3441asm13124863a91.5.2026.12.22.06.24.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 06:24:44 -0800 (PST)
From: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
To: Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org,
        faisal.hassan@oss.qualcomm.com
Subject: [PATCH v4 1/2] usb: dwc3: gadget: fix DMA mapping leak of requests without TRBs
Date: Tue, 22 Dec 2026 19:54:37 +0530
Message-Id: <20261222142438.3231920-2-faisal.hassan@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=NZtzRGD4 c=1 sm=1 tr=0 ts=6b2a882f cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=jIQo8A4GAAAA:8 a=Q5tkd2OBlz4b3Mc1XJkA:9
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA0MSBTYWx0ZWRfX/1btuplNYOYy
 IOvdglnweEz7n2wtE4xRBLulUpGCDCm1EFbA5LBjFSqwhwLBKdy9lY4W520lRZ7pj3WlOIheus3
 qKjjvBvxbSKwnotwbnKyFGqA7ZrIUwJ+bFqiJ9abnpRnv7oqd3npL4ERBVLKRbXPQvlFJsT7ufN
 Fl8/L8q9/XxYIBLnLksM1Hin+dq6SpyU/XAoqBUvEkNroYRwXBvVwGNXhA6y0gPnWx7aNO2FFPP
 uRUcTuIWWWyhBk5KcNoB4SmY7hxdOLHWUszp0YhR6W2p9gploRslRAsZYhA3CK2I9PZNogNth0a
 YP9O9FpmKcGjAjoVi0lIDnTTuthUkNcikuyS0yO1WhNk60OXQxyva+1MWeK2dqP+07axCBuCJ61
 3gaLyvMNz5ga75C5bst/izz0agRKS7emzN7dM3D521aOibeX46XJy5YhofSUty6/sFNUYiuBo4P
 QwOcQw71/0weVhgqhvA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA0MSBTYWx0ZWRfX1ZQOel/+avjs
 GB6AnLh25/YJK82SW6aCX7OHhxcm58vdvSb7EQrekJYw/Br+J2ReT1kRi+UItUfJfT4bzrfzllv
 F51dipG4/TGrzPer0VQnJXn/PmAC8Vk=
X-Proofpoint-GUID: V58Da8Uxyt7w2kDhEdqUJcv75f_CG2AU
X-Proofpoint-ORIG-GUID: V58Da8Uxyt7w2kDhEdqUJcv75f_CG2AU
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 adultscore=0 spamscore=0 bulkscore=0
 malwarescore=0 clxscore=1015 priorityscore=1501 suspectscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220041

dwc3_prepare_trbs() maps pending requests lazily. A request that needs
more TRBs than are currently free is left on the pending list, mapped
but with req->trb unset, and is mapped again on the next kick.

dwc3_gadget_del_and_unmap_request() only unmaps requests that have
req->trb set, so dequeuing such a request, or failing it on
disconnect, leaks its mapping. With an IOMMU or swiotlb this leaks
IOVA space or bounce buffers.

Track the mapped state in req->mapped, skip the mapping if it is
already done, and unmap unconditionally on giveback.
usb_gadget_unmap_request_by_dev() does nothing for a request that is
not mapped.

Fixes: cdb55b39fab8 ("usb: dwc3: gadget: lazily map requests for DMA")
Cc: stable@vger.kernel.org
Signed-off-by: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
Acked-by: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
---
 drivers/usb/dwc3/gadget.c | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/drivers/usb/dwc3/gadget.c b/drivers/usb/dwc3/gadget.c
index 702cbc8475a8..623a6b0e316a 100644
--- a/drivers/usb/dwc3/gadget.c
+++ b/drivers/usb/dwc3/gadget.c
@@ -203,9 +203,9 @@ static void dwc3_gadget_del_and_unmap_request(struct dwc3_ep *dep,
 	if (req->request.status == -EINPROGRESS)
 		req->request.status = status;
 
-	if (req->trb)
-		usb_gadget_unmap_request_by_dev(dwc->sysdev,
-				&req->request, req->direction);
+	usb_gadget_unmap_request_by_dev(dwc->sysdev, &req->request,
+					req->direction);
+	req->mapped = false;
 
 	req->trb = NULL;
 	trace_dwc3_gadget_giveback(req);
@@ -1659,10 +1659,14 @@ static int dwc3_prepare_trbs(struct dwc3_ep *dep)
 	list_for_each_entry_safe(req, n, &dep->pending_list, list) {
 		struct dwc3	*dwc = dep->dwc;
 
-		ret = usb_gadget_map_request_by_dev(dwc->sysdev, &req->request,
-						    dep->direction);
-		if (ret)
-			return ret;
+		if (!req->mapped) {
+			ret = usb_gadget_map_request_by_dev(dwc->sysdev,
+						&req->request, dep->direction);
+			if (ret)
+				return ret;
+
+			req->mapped = true;
+		}
 
 		req->start_sg		= req->request.sg;
 		req->num_pending_sgs	= req->request.num_mapped_sgs;
-- 
2.34.1

