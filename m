Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798395790;
	b=s9S9wZzMk7iMJBfGy/xlu0AB25MSe0vBAH5UGP8N4EjyzGWnyPcvfIwo0uLuV/e8+SsQ
	 DpaF8cJDBvYdiENnoYeviU7JxcxMPb10I2cpMDTHwMCu90YyIVbjpq0lq8q1VMGDUnTaO
	 0ZrStNd1Qo1/W8jnBlfjNrnV+uUKKQtmmqk79tR7f2jj3I8laL51snwfvCL7lOA2tPRRZ
	 uaDaRDim8J2BlMOd2O1VdyVichmaEaevKS99WGt5jGeDH9sWAyAajStau4SdeFyoT3b6s
	 smkp0TxSnnw2nVt+QzkXmoeRSfneOrYfavZwbriOd1RwT31IabkNzmYJZ0ZMS7VLxuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798395790;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=4tGChAIcv/F038bRgxSpwAYxiYKbv91FRgI90bKvoAE=;
	b=cWmRkiweXlnQuAX2FfY6BEPnMRYIilkxU+GXtmEK85r0u8dAzUfSJRB1PPuh8Tt/qPLf
	 yGlXA1RNmwjGRm0pbiL7E+65JGNem2derIO7KoILcQsptn82nmUU6of71h7th9WErkWbT
	 QkTKpjtF90oUzUw+BoBXaZBQ8a5E6PCe7I/NTXgm8TWIKQVSDSoSiYDIni3yMeqEoqYjU
	 W/3k7JHmrv1R3Cpg1gM8CIgK05MwXiX17SsCtwQujflLe6PGt6tvne68lCbiL2G7J0QGk
	 v86+zZJ8w7t2rUyIyFzAdZ17oe9mWiB2mMGtyU5AdMbjs3t1H9qbRWIMU4ZBLrhiyiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=V2nSDCB3;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bSNYBMiP;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E64B4606A32A
	for <linux-usb@vger.kernel.org>; Sun, 27 Dec 2026 18:23:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E64B4606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=V2nSDCB3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bSNYBMiP
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BRBlR40949496
	for <linux-usb@vger.kernel.org>; Sun, 27 Dec 2026 18:23:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=4tGChAIcv/F
	038bRgxSpwAYxiYKbv91FRgI90bKvoAE=; b=V2nSDCB3bdTTrxfPJ6mxpw/yjoT
	YGp964vZUlBhR5iRJ+KWFZPinZAsR4xpYjRUx4F82kC4hjuTWFcWnVX+4TZiqPaN
	vE49k0ejj04zwrzEpKlTlYkCY8ZDi6a8wFHBPFSuL3mjHomYtzzhCuJhR9haeINL
	Xjd3oFloVSenA/xbP3i7zHVnIQbBbyQsnq7MO4kZ6oTq5MS92DBJ/ZiFMmi6iKyR
	4IX0gbzhGcOqMkNctaeoj0dwrN3VB5/3aBSzIqZU4MMECyr0mLq4FgxTEwiXOB2z
	sbE0FHlcoHG0XdBCJN7mv+oWs1ahUm6vj6u95p+rZw7Jv8zNjEPXmPVIZjw==
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt39fb2bg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-usb@vger.kernel.org>; Sun, 27 Dec 2026 18:23:09 +0000 (GMT)
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1d46385cbf3so4348719c88.1
        for <linux-usb@vger.kernel.org>; Sun, 27 Dec 2026 10:23:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798395788; x=1799000588; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4tGChAIcv/F038bRgxSpwAYxiYKbv91FRgI90bKvoAE=;
        b=bSNYBMiP/AEWAGGbu+52lYN/toutJx5ykni36P9VDLVC4EFJCx0AMxXcAnGvePH/ad
         CGAIYfKMFq9cAFiB+/MQUoK4e1DB2mNQqo9ROjLOCOchn4PMnczW4haGCYzJxoqnFPml
         XKjNThkvLR8VQ7ROyTDe4I3pTg2F8MSl4HCVSqeTU7sb64ypHELlPjJ7G/ocGK/vJ91I
         mb8KeRG9WZ826Pene3zxeKDEGi+s/P2zLSN2NwfBRiKvAf9sc/tD8dZ9VRFEJpNi3qX5
         yWsYNjBEvQS7ePyfrVQqSyZ3Qbo7Lry4ymA6mXcnHD+ytZ/g/IA8tkvc9ALCeJHoZVlS
         TMHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798395788; x=1799000588;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4tGChAIcv/F038bRgxSpwAYxiYKbv91FRgI90bKvoAE=;
        b=yvFe9xc/RP3F6wRxks0u1ShBwt9S2IocrwU1lb9OyYDZM3rgwxbGIhu9vEzAZ0f/uO
         h9RwqS99xOCGWuHeQ0GnHLiu0WckMeGgq5wbxKovhS/RZdGHYFenK9DxB3wCIf+952Zv
         r1b8vLzG7EXBg5SiwqdjHUaoQIMCRNCAbR173zjfzSUFlIEX6eudaNRYrMIJxYODxOWB
         HEBnxR4FDQPyRS7ClUqO6jv5K4HgWCg7wjoLLiHqfA8FnDWmPND9IQsC7xRhHAtzDmJL
         0AKi6BGo6x/ie+xfKD0b3Ha3lznWvtSkIPXmjSkcb6xYLPBCfIwKk2rdMGvTHgiva5y1
         Z8lw==
X-Gm-Message-State: AB4q+uFRtzMEoGeyyXKSyiISzUKQHu2MP2kUdRcf5esjXSLZoAPkfMHk
	Kl62lWdDfleX4f5oquN7Ogj3z3q08ljVnagxcFpY/Xv/E+cxpQT/HYuI4jTmW9iFNjIUEil2dna
	iDBA5VvhmdRcChvsb/MZt32uiak5lvIlG58y2Y0SXvAxdXd8V9UUVY7yCVanWhIiQUHrbnzU=
X-Gm-Gg: AZFdTZdcUl/IwqER0DabyogWmqHv9Ls62UTbF2QstMfiX7oPnFBKjAOAIjvVc0lKNrH
	NVb26MhVL07t3O7g9USyxkj/az4VfOHv16eI2WY0qy19zBEfRSI2mYcKjLLMSrev6THDzCB+xeJ
	8a3+P/phjQoKNi/fqgHc4F3y11+WPU2uXmUAkomDQo3nbZLbzyRK2p90chrGaIN+Ibcwg/2DTdT
	x6knkYdbbCofnyAAqKmJhAIed6WPpdwxHCkfZ6BaA5kjwcNG9LhAUUK0a5/kR6TgG+AvKvuKrUe
	Ix+f2PF0p3o9JbublWmp5OXWcRJbi4GzcodGW3AeVGXDRrT2WYFZ0dEF3EIiBA+svQlPUhtjkRK
	D1jgw+1YbICbc3gJfRAhVFVTn9rryFRVv45xGm1XnjnOmCrX7Sjnk9Tl17E71qswjrMbOpyfh7b
	rkqwo9BsBaGMrcY3nS
X-Received: by 2002:a05:701b:450c:20b0:1b7:79d2:99d9 with SMTP id a92af1059eb24-1c9b818888fmr17713188c88.18.1798395788492;
        Sun, 27 Dec 2026 10:23:08 -0800 (PST)
X-Received: by 2002:a05:701b:450c:20b0:1b7:79d2:99d9 with SMTP id a92af1059eb24-1c9b818888fmr17713160c88.18.1798395787779;
        Sun, 27 Dec 2026 10:23:07 -0800 (PST)
Received: from hu-faisalh-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb472absm84337086c88.8.2026.12.27.10.23.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 10:23:07 -0800 (PST)
From: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
To: Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org,
        faisal.hassan@oss.qualcomm.com
Subject: [PATCH v5 1/2] usb: dwc3: gadget: fix DMA mapping leak of requests without TRBs
Date: Sun, 27 Dec 2026 23:52:59 +0530
Message-Id: <20261227182300.1387428-2-faisal.hassan@oss.qualcomm.com>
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
X-Proofpoint-GUID: LxvpPW46X8hZ9yfLzV8eLERu-Dxpoqvz
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDA3MyBTYWx0ZWRfX4G3NM1PriU3X
 Y6HxUAhv2flGY7yWboP+sTr+pwBT6DxC2nmPb7ywZQOIwjhTbRXSPJiTLyYaJGv6HFkvMQQJPEC
 kmmXxa2EIgeGRJNSSyPOREigXYGcJudyxQnp3WplmfLBvKjp2te2e5soMtNcV+7xpyMJYQn9TTY
 uaV7HqVytHcV169IO7FJWyQt3BCaW2Kn77lJslFkRqiVv/gZkH7xjXpJGSbXikyvg9Eki4L1GxI
 OIggBZf1oJGCMQUUAABCsG3xC5ogEcMl0ABZhsdbmDPYw4Ul562QX5wJ5DmC83nixuipP6cGpI4
 //iiCRrTwzxY4+7th/Na38Cq96D3UU+dpjzXMENYOj73YNwOfPLQMwYQqFbtM7zs2KeWF1ZYBJ/
 9+l8xGGDGYCpTTGy3CW5bUzs31994ohe/ni9WKovFo1h9OEr6DYcIVFZLGnRiJNpMZ0e9e4gMCa
 RFuSyW3hFviiuXaUZGw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDA3MyBTYWx0ZWRfX1sHXKuuMI1RU
 pqwf22LCI5JeH+hLxSSNjbj3jcHmMWtHAvnBWhffgzGVkhigZe/CCwEhEaeZ51dU5FQMRPmJYfG
 MvFk//NDCT9BybOT7FuZxLj5DjaRsbU=
X-Proofpoint-ORIG-GUID: LxvpPW46X8hZ9yfLzV8eLERu-Dxpoqvz
X-Authority-Analysis: v=2.4 cv=G/OJgNk5 c=1 sm=1 tr=0 ts=6b31578d cx=c_pps
 a=SvEPeNj+VMjHSW//kvnxuw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=jIQo8A4GAAAA:8 a=Q5tkd2OBlz4b3Mc1XJkA:9
 a=Kq8ClHjjuc5pcCNDwlU0:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-27_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 impostorscore=0 spamscore=0 adultscore=0 clxscore=1015
 lowpriorityscore=0 suspectscore=0 phishscore=0 bulkscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612270073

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
index 9164698fffd8..fd6786345ae9 100644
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

