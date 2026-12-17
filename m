Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797497257;
	b=4taxbdFmAZXIlv0Qhr9Rr1ivc0Xd66QxRjQxggVSL6FqYFvMOLczgmlt8iJnmvjs4oft
	 bmHhHxq60SX4JTaNrJGKk4roG0c96KYg07UQaVexMKAz8OIewleQlpLdzY59DjxzUDrgh
	 Wa8+Dzlo4hxtc/5b0ARIHOILYOaDTxQAbwgudOFhLFN0mYeTMLeDPyXkZ01jyTk6g+2tr
	 +7yoJMuXMFWVGZOQKS8rvb1rXYQAlsa/uCSbH6uiXsUDTfMprSzpun9SstMv7aOX2BVjQ
	 SCsjBGJtMys+atXGdKtcWAaHPeA7SSyeGKZugOqiqMciR/RRJRRX/qWMPkGoeYtnr3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797497257;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Reinject:X-QCInternal:
	 X-QCInternal:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=uKwV0zLCfy0pShzxL3hkUrLCDMWuqcRTFKhahlkvxa8=;
	b=pFZAD3LCquucvP1/WCt6L+aqX8r+5uwbCNxc0TqLUjxpT49v4r9iDElH7Ebq8gTt08dL
	 0dDmyQ3vzqs210wxYphYmh0ZYVkvwwlRYwbykBs7tevYMN0bR3y9wmNaOyl6WCMmkEDEm
	 RDwVKEoqNVBYKV/ea3FFJe6mu6eisUqO55BGBvVn1H3nxP7SdJxUgkasd4q9bjnqVb9VX
	 N7+GV0fcJclZPAWRKsZnd8BixmQ2UT/A5u3xbUgM5NRkbIN1oKYRNmgiS9aZLkp5WtfH6
	 nFKKZnh/owO9mvUAfABrJlb5BquCPkNFrjXF9+6IgLztl8GW0MXfrsJjLLNbsD/t8Ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nVeoj3Yi;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C2C4606A695;
	Thu, 17 Dec 2026 08:47:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C2C4606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nVeoj3Yi
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7c3c5806589;
	Thu, 17 Dec 2026 08:47:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=uKwV0zLCfy0pShzxL3hkUrLCDMWuqcRTFKh
	ahlkvxa8=; b=nVeoj3YiRUKTrSlibmBMeMBJHabOd1uzDxtyJLV+RbnlrZWxfPU
	glOW3/TK9aEGY64Sg5B/fSZztbtvXfudwwiTUNn1cUxBvpVahXE7lTNtkgtDPwJF
	JQr0QsTmUrEeUW6tAqkYmjbdnoyP4IljlZuGjOK40GugFPwrTIuda3RQYEEQUk/w
	/vDe1HBk4sjVu9XnLz5EA3/JncVyIEW/naHh2A6i/HyEIuUAHRVdWo3yp/D4DYol
	JzVJ5V+L/K07oHiWFDK6aowfQehGIslcUG/UBO1QKO/GQqvStX2dZSUX/q0crLuT
	8SGo2ifUL55hxURTK8TY0K/EAb4wAIbJCeQ==
Received: from apblrppmta01.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com [103.229.18.19])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkv9cv4np-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 17 Dec 2026 08:47:35 +0000 (GMT)
Received: from pps.filterd (apblrppmta01.qualcomm.com [127.0.0.1])
	by APBLRPPMTA01.qualcomm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH8j8Mc305283;
	Thu, 17 Dec 2026 08:47:32 GMT
Received: from hu-devc-hyd-u24-a.qualcomm.com (hu-jthomasp-hyd.qualcomm.com [10.147.253.101])
	by APBLRPPMTA01.qualcomm.com (PPS) with ESMTPS id 6BH8lWt6309592
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 17 Dec 2026 08:47:32 +0000 (GMT)
Received: by hu-devc-hyd-u24-a.qualcomm.com (Postfix, from userid 4845913)
	id 25EBA21CB5; Thu, 17 Dec 2026 14:17:32 +0530 (+0530)
From: Jeff Thomas Pampackal <jeff.pampackal@oss.qualcomm.com>
To: gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org,
        prostitisgabriel@gmail.com,
        Jeff Thomas Pampackal <jeff.pampackal@oss.qualcomm.com>
Subject: [PATCH] usb: gadget: f_fs: defer mm teardown during AIO completion
Date: Thu, 17 Dec 2026 14:17:15 +0530
Message-ID: <20261217084715.2146163-1-jeff.pampackal@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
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
X-Proofpoint-Reinject: loops=2 maxloops=12
X-QCInternal: smtphost
X-QCInternal: smtphost
X-Authority-Analysis: v=2.4 cv=G+aJgNk5 c=1 sm=1 tr=0 ts=6b23a1a7 cx=c_pps
 a=Ou0eQOY4+eZoSc0qltEV5Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8 a=tfFCo6DTah99csKg0gsA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAzNCBTYWx0ZWRfX7CzU9yAbenLW
 9sAZdyBnArXGT9KIfkMZHg1TaRZpFevGur0bdUpEgNalu92vnuquw7PtRJI3gimop3F4RFt+uPj
 R3ylb+lz/Ghn8OnNhjDd+OCviXCGSvk=
X-Proofpoint-ORIG-GUID: 4HmxC7qM800ubn_qo4jAN08UL39PM0FU
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAzNCBTYWx0ZWRfX+yYFzrBiK55/
 Op6BU2c7OzyP0vB6AzxgPduyJyb12/lJwrjKIrkiAUIKdbfmkXk0b3VdpxhGT2SKGVWpOdGNiTz
 QiC8B1lvJiuwH9moKpC7w6f+KrHtILGGGVZGf3YWqv0/XP4Zgg06gpBvgCDyGHhuZrbaheICsr1
 oKir1sxzyr3inHm/oa5I84vce9KD9yYmuJDg/sybVgBC51D2m62oQZYE+KDkamORMLS04SpRkLa
 bCIW/LgDertZquMzcATrV7k5CNSZ3+90eVXeyTeP47712XkqhLpR1+xaW9NZuFIHWy68pSncjkP
 5F/j3CNqONuVsWAVyBueQa+T3/EakZ/IuQ63mE+dLbfw8z4p7SYtYa7QmXKszoeFgN0hvFLa6IR
 yKKypqWQJAl4B5W/cdAbZ7M9G62zB0n9GWChZ4txadeAoXR7lc/5S2zHaYtBStk7CV58yApNne0
 3Py6jsMyHTcGpaMTJjw==
X-Proofpoint-GUID: 4HmxC7qM800ubn_qo4jAN08UL39PM0FU
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1011 adultscore=0 priorityscore=1501
 lowpriorityscore=0 phishscore=0 impostorscore=0 bulkscore=0 suspectscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170034

FunctionFS supports asynchronous I/O requests that are completed
through ffs_user_copy_worker(). For asynchronous reads, the worker
temporarily accesses the submitting task's memory context to copy
received USB data into the userspace buffer.

The FunctionFS memory-lifetime handling keeps the mm_struct valid
while asynchronous requests are pending. During completion,
mmget_not_zero() acquires an active reference to the address
space, which is subsequently released using mmput() after the
userspace copy operation.

If mmput() releases the final active reference, it can trigger
synchronous memory teardown through __mmput(). This teardown
calls exit_aio(), which may wait for outstanding asynchronous
I/O operations to complete.

If these operations require completion processing on the same
ordered FunctionFS workqueue, the worker can become blocked
waiting for work that cannot execute. During USB gadget teardown,
ffs_func_unbind() waits for the FunctionFS workqueue to drain,
potentially resulting in a deadlock.

This condition was observed during USB gadget teardown, where
ffs_user_copy_worker() was blocked in exit_aio() while
ffs_func_unbind() was waiting for the workqueue to drain.

Replace mmput() with mmput_async() in ffs_user_copy_worker()
to defer final memory teardown to a separate kernel workqueue
context. This allows the FunctionFS worker to continue processing
AIO completions without synchronously waiting for memory teardown.

Signed-off-by: Jeff Thomas Pampackal <jeff.pampackal@oss.qualcomm.com>
---
 drivers/usb/gadget/function/f_fs.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/usb/gadget/function/f_fs.c b/drivers/usb/gadget/function/f_fs.c
index fb485cbaa495..ae429f6479b7 100644
--- a/drivers/usb/gadget/function/f_fs.c
+++ b/drivers/usb/gadget/function/f_fs.c
@@ -867,7 +867,7 @@ static void ffs_user_copy_worker(struct work_struct *work)
 			kthread_use_mm(io_data->mm);
 			ret = ffs_copy_to_iter(io_data->buf, ret, &io_data->data);
 			kthread_unuse_mm(io_data->mm);
-			mmput(io_data->mm);
+			mmput_async(io_data->mm);
 		} else {
 			ret = -EFAULT;
 		}
-- 
2.43.0

